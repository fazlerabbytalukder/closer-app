// FirebaseBackend: CloserBackend on Firestore / Storage / Functions / FCM.
//
// Server contract: functions/src/*.ts (callables in europe-west1) and
// firestore.rules. Anything with a limit, reward or secret is decided by a
// callable; the app writes only its own profile, countdowns and a few pair
// settings (widgetTheme[self], questionPack, timezone).

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/data/firebase/fcm_background.dart';
import 'package:closer_app/core/data/firebase/firebase_setup.dart';
import 'package:closer_app/core/data/firebase/saved_image_urls.dart';
import 'package:closer_app/core/data/firebase/send_queue.dart';
import 'package:closer_app/core/data/firebase/server_errors.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/chat_library.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/device_timezone.dart';
import 'package:closer_app/core/services/emoji_support.dart';
import 'package:closer_app/core/services/event_alarms.dart';
import 'package:closer_app/core/services/notification_preview.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_compress/video_compress.dart';

/// Limits the app maps to [LimitReachedException] (shows the paywall).
const _paywallLimits = {'sends', 'countdowns', 'plus', 'packs', 'calls'};

class FirebaseBackend implements CloserBackend {
  // Classic constructor syntax, kept for readability.
  FirebaseBackend({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
    FirebaseStorage? storage,
    FirebaseFunctions? functions,
  }) : _authOverride = auth,
       _dbOverride = firestore,
       _storageOverride = storage,
       _functionsOverride = functions;

  static const region = firebaseRegion;

  final FirebaseAuth? _authOverride;
  final FirebaseFirestore? _dbOverride;
  final FirebaseStorage? _storageOverride;
  final FirebaseFunctions? _functionsOverride;

  FirebaseAuth get _auth => _authOverride ?? FirebaseAuth.instance;
  FirebaseFirestore get _db => _dbOverride ?? FirebaseFirestore.instance;
  FirebaseStorage get _storage => _storageOverride ?? FirebaseStorage.instance;
  FirebaseFunctions get _functions => _functionsOverride ?? FirebaseFunctions.instanceFor(region: region);

  Future<void>? _googleInit;
  // Lives as long as the backend (app lifetime).
  // ignore: cancel_subscriptions
  StreamSubscription<User?>? _authSub;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _userSub;
  StreamSubscription<String>? _tokenSub;

  /// Cached current pair id (from the signed-in user's doc).
  String? _pairId;

  /// In-flight [_ensureUserDoc], so sign-in and the user stream don't race.
  Future<void>? _userDocTask;

  /// True while [deleteAccount] runs. The server deletes the profile but the
  /// local ID token stays valid for a while, so nothing may write it back.
  bool _deletingAccount = false;

  /// True while [signInWithEmail] runs: the server writes the demo profile,
  /// so an empty one mustn't be made first.
  bool _openingDemo = false;

  /// Date key of the latest daily question seen by [watchTodayQuestion].
  String? _latestQuestionDate;
  String? _fcmToken;
  final Map<String, Future<String?>> _urlCache = {};
  final SavedImageUrls _savedUrls = SavedImageUrls();

  /// Capsule content never changes once written.
  final Map<String, CapsuleContent> _capsuleCache = {};

  /// Sends made offline, delivered by [_flushQueue].
  final SendQueue _queue = SendQueue();
  Future<void>? _flushing;
  Timer? _retryTimer;
  // Live as long as the backend (app lifetime).
  // ignore: cancel_subscriptions
  StreamSubscription<List<ConnectivityResult>>? _netSub;
  AppLifecycleListener? _lifecycle;

  @override
  String get name => 'firebase';

  @override
  bool get isSimulated => false;

  // ------------------------------------------------------------------ init

  @override
  Future<void> init() async {
    await initCloserFirebase();
    // Fail a stalled upload in 30 s (default 10 min) so it can be queued.
    _storage.setMaxUploadRetryTime(const Duration(seconds: 30));
    _authSub ??= _auth.authStateChanges().listen(_onAuthChanged);
    // Offline queue: retry when the network comes back or the app returns.
    _netSub ??= Connectivity().onConnectivityChanged.listen((r) {
      if (_isOnline(r)) unawaited(_flushQueue());
    });
    _lifecycle ??= AppLifecycleListener(onResume: () => unawaited(_flushQueue()));
  }

  void _onAuthChanged(User? user) {
    unawaited(_userSub?.cancel());
    _userSub = null;
    _pairId = null;
    final check = _sessionOk(user);
    if (user == null || _deletingAccount) return;
    unawaited(setSignedOutOnThisPhone(signedOut: false));
    // Don't read (or recreate) the profile of an account that may be gone.
    unawaited(
      check.then((ok) {
        if (ok && _auth.currentUser?.uid == user.uid && _userSub == null) _watchUser(user);
      }),
    );
  }

  void _watchUser(User user) {
    _userSub = _db
        .doc('users/${user.uid}')
        // Metadata changes too, to see the server confirm a missing doc.
        .snapshots(includeMetadataChanges: true)
        .listen((snap) {
          // Sign-in made offline couldn't create the profile; do it now.
          // But the profile also disappears when the account is deleted
          // (another phone, an admin): check the account first, or this
          // would bring a deleted user's profile back.
          if (!snap.exists && !snap.metadata.isFromCache) {
            unawaited(
              _stillValid(user)
                  .then((ok) => ok ? _ensureUserDoc(user) : null)
                  .catchError((Object e) => debugPrint('FirebaseBackend user doc: $e')),
            );
          }
          final first = _pairId == null;
          _pairId = snap.data()?['pairId'] as String?;
          // Sends queued in an earlier session go out once we know the pair.
          if (first && _pairId != null) unawaited(_flushQueue());
        }, onError: (Object e) => debugPrint('FirebaseBackend user stream: $e'));
  }

  Future<void> _ensureGoogle() => _googleInit ??= GoogleSignIn.instance.initialize();

  // ------------------------------------------------------------------ auth

  @override
  Stream<String?> authState() => _auth.authStateChanges().asyncMap((u) async {
    if (u == null) return null;
    return await _sessionOk(u) ? u.uid : null;
  });

  /// The session restored from the phone on launch is checked once (see
  /// [_stillValid]); later sign-ins come straight from the server.
  // Starts once from the first auth event (see _sessionOk); forgotten once
  // it's found invalid (see _stillValid).
  Future<bool>? _savedSession;
  String? _savedSessionUid;
  bool _startupSeen = false;

  /// Called for every auth event by both listeners. The first event ever
  /// seen is the saved session: start its check (null: nothing saved).
  Future<bool> _sessionOk(User? u) {
    if (!_startupSeen) {
      _startupSeen = true;
      if (u != null) {
        _savedSessionUid = u.uid;
        _savedSession = _stillValid(u);
      }
    }
    if (u == null) return Future.syncValue(false);
    return u.uid == _savedSessionUid ? _savedSession! : Future.syncValue(true);
  }

  /// The account saved on the phone may have been deleted (on another phone,
  /// or by an admin). Without this check the app would open on cached data
  /// (Home) and only then fall back to sign-in. Offline or slow: trust it.
  Future<bool> _stillValid(User user) async {
    try {
      await user.reload().timeout(const Duration(seconds: 4));
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'user-disabled' || e.code == 'user-token-expired') {
        debugPrint('Saved session is no longer valid (${e.code}): signing out');
        await signOut().catchError((Object _) {});
        // A later sign-in with the same account is a fresh session, not this
        // rejected one.
        _savedSessionUid = null;
        return false;
      }
      return true;
    } on Object {
      return true;
    }
  }

  @override
  String? get currentUid => _auth.currentUser?.uid;

  String get _uid {
    final uid = currentUid;
    if (uid == null) throw const CloserException('Please sign in first.');
    return uid;
  }

  @override
  Future<void> signInWithGoogle() async {
    if (useFirebaseEmulator) {
      await _signInOnEmulator();
      return;
    }
    await _ensureGoogle();
    final GoogleSignInAccount account;
    try {
      account = await GoogleSignIn.instance.authenticate();
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const CloserException('Sign-in was cancelled.');
      }
      // No Google account on the phone (Android reports "no credential").
      if ((e.description ?? '').startsWith('No credential')) throw const NoGoogleAccountException();
      throw const CloserException('Google sign-in failed. Please try again.');
    }
    final idToken = account.authentication.idToken;
    if (idToken == null) {
      throw const CloserException('Google sign-in returned no ID token.');
    }
    final cred = await _auth.signInWithCredential(GoogleAuthProvider.credential(idToken: idToken));
    final user = cred.user;
    if (user == null) throw const CloserException('Sign-in failed.');
    await _ensureUserDoc(user, displayName: account.displayName, photoUrl: account.photoUrl);
  }

  @override
  Future<void> signInWithEmail(String email, String password) async {
    final demo = email.trim().toLowerCase() == demoEmail;
    _openingDemo = demo;
    try {
      final UserCredential cred;
      try {
        cred = await _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
      } on FirebaseAuthException catch (e) {
        throw _emailError(e, 'Sign-in failed. Please try again.');
      }
      final user = cred.user;
      if (user == null) throw const CloserException('Sign-in failed.');
      if (!demo) return await _ensureUserDoc(user);
      try {
        // Making the photos and the rest takes about 5 seconds, a bit more
        // when the server was asleep.
        await _call('openDemo', {'timezone': await deviceTimezone()}, timeout: const Duration(seconds: 45));
      } on Object {
        // Without it they'd be left alone at "Invite your person". Nothing
        // of theirs is on this phone yet, so there's no signOut() here: it
        // asks the server again, a minute more of loading when it's silent.
        await setSignedOutOnThisPhone(signedOut: true);
        await _auth.signOut();
        rethrow;
      }
      _openingDemo = false;
      await _ensureUserDoc(user);
    } finally {
      _openingDemo = false;
    }
  }

  @override
  Future<void> signUpWithEmail(String email, String password) async {
    // No one owns a .test address; the reviewers' account has one.
    if (email.trim().toLowerCase().endsWith('.test')) throw const CloserException('That doesn’t look like an email.');
    final UserCredential cred;
    try {
      cred = await _auth.createUserWithEmailAndPassword(email: email.trim(), password: password);
    } on FirebaseAuthException catch (e) {
      throw _emailError(e, 'Couldn’t make the account. Please try again.');
    }
    final user = cred.user;
    if (user == null) throw const CloserException('Couldn’t make the account. Please try again.');
    unawaited(user.sendEmailVerification().catchError((Object e) => debugPrint('verification mail: $e')));
    await _ensureUserDoc(user);
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      // Saying so would tell anyone who has an account here.
      if (e.code == 'user-not-found') return;
      throw _emailError(e, 'Couldn’t send the email. Please try again.');
    }
  }

  static Exception _emailError(FirebaseAuthException e, String otherwise) {
    debugPrint('Email account: ${e.code}');
    return switch (e.code) {
      'network-request-failed' => const NetworkException(),
      'too-many-requests' => const CloserException('Too many tries. Please wait a moment and try again.'),
      'invalid-email' => const CloserException('That doesn’t look like an email.'),
      'email-already-in-use' => const CloserException(
        'That email already has an account. Sign in, or continue with Google.',
      ),
      'weak-password' => const CloserException('Choose a stronger password.'),
      'invalid-credential' ||
      'user-not-found' ||
      'wrong-password' => const CloserException('That email or password isn’t right.'),
      _ => CloserException(otherwise),
    };
  }

  /// Emulator only: real Google sign-in needs a real Firebase project, so
  /// sign in with a fake Google account the Auth emulator accepts. Each
  /// install keeps its own account, so two phones are two different people.
  Future<void> _signInOnEmulator() async {
    const key = 'emulator_tester_id';
    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString(key);
    if (id == null) {
      final rnd = Random.secure();
      id = List.generate(6, (_) => rnd.nextInt(36).toRadixString(36)).join();
      await prefs.setString(key, id);
    }
    final name = 'Tester ${id.substring(0, 4).toUpperCase()}';
    // The Auth emulator accepts an unsigned JSON "ID token".
    final fakeIdToken = jsonEncode({
      'sub': 'tester-$id',
      'email': 'tester-$id@example.com',
      'email_verified': true,
      'name': name,
    });
    final cred = await _auth.signInWithCredential(GoogleAuthProvider.credential(idToken: fakeIdToken));
    final user = cred.user;
    if (user == null) throw const CloserException('Sign-in failed.');
    await _ensureUserDoc(user, displayName: name);
  }

  Future<void> _ensureUserDoc(User user, {String? displayName, String? photoUrl}) async {
    if (_deletingAccount || _openingDemo) return;
    await (_userDocTask ??= _ensureUserDocOnce(
      user,
      displayName: displayName,
      photoUrl: photoUrl,
    ).whenComplete(() => _userDocTask = null));
  }

  Future<void> _ensureUserDocOnce(User user, {String? displayName, String? photoUrl}) async {
    final ref = _db.doc('users/${user.uid}');
    final DocumentSnapshot<Map<String, dynamic>> snap;
    try {
      snap = await ref.get();
    } on FirebaseException catch (e) {
      // Firestore not reachable yet: stay signed in. The user stream in
      // _onAuthChanged creates the doc once the server confirms it's missing.
      if (e.code == 'unavailable') return;
      rethrow;
    }
    final timezone = await deviceTimezone();
    if (snap.exists) {
      // Not waited for: without a connection it only ends once it's back,
      // and signing in would keep loading until then.
      unawaited(
        ref.update({'timezone': timezone}).catchError((Object e) {
          debugPrint('timezone: $e');
        }),
      );
      return;
    }
    await ref.set({
      'displayName': _clip(user.displayName ?? displayName ?? '', 40),
      'photoUrl': user.photoURL ?? photoUrl,
      'pairId': null,
      'ageConfirmed18': false,
      'notificationPrefs': const NotificationPrefs().toJson(),
      'locale': PlatformDispatcher.instance.locale.languageCode,
      'timezone': timezone,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> signOut() => _signOut(unregister: true);

  Future<void> _signOut({required bool unregister}) async {
    // Pushes that still reach this phone are dropped from here on (the
    // token may stay registered: offline, or notifications were off so
    // this run never read it).
    await setSignedOutOnThisPhone(signedOut: true);
    // This account's calendar alarms are no one's now.
    try {
      await EventAlarms.sync(const <Countdown>[], await SharedPreferences.getInstance());
    } on Object catch (e) {
      debugPrint('sign-out alarms: $e');
    }
    if (!useFirebaseEmulator) {
      var token = _fcmToken;
      try {
        // Classic registration tokens, as in registerDevice.
        // ignore: deprecated_member_use
        if (unregister) token ??= await FirebaseMessaging.instance.getToken();
        if (unregister && token != null) await _call('registerFcmToken', {'token': token, 'remove': true});
      } on Object catch (_) {}
      try {
        // A new token is made at the next sign-in; this one stops working.
        // The classic-token counterpart of getToken above.
        // ignore: deprecated_member_use
        await FirebaseMessaging.instance.deleteToken();
      } on Object catch (_) {}
    }
    await _tokenSub?.cancel();
    _tokenSub = null;
    _fcmToken = null;
    _urlCache.clear();
    await _savedUrls.clear();
    if (!useFirebaseEmulator) {
      try {
        await _ensureGoogle();
        await GoogleSignIn.instance.signOut();
      } on Object catch (_) {}
    }
    await _auth.signOut();
  }

  // ----------------------------------------------------------------- users

  @override
  Stream<AppUser?> watchUser(String uid) => _db
      .doc('users/$uid')
      .snapshots()
      .map((s) => s.exists ? AppUser.fromJson(uid, s.data()!) : null)
      .transform(_nullOnPermissionDenied());

  @override
  Future<void> updateProfile({String? displayName, String? photoFilePath}) async {
    final uid = _uid;
    final update = <String, Object?>{'updatedAt': FieldValue.serverTimestamp()};
    if (displayName != null) update['displayName'] = _clip(displayName.trim(), 40);
    if (photoFilePath != null) {
      final ref = _storage.ref('users/$uid/avatar.jpg');
      await ref.putFile(File(photoFilePath), SettableMetadata(contentType: _contentType(photoFilePath)));
      update['photoUrl'] = await ref.getDownloadURL();
    }
    await _db.doc('users/$uid').set(update, SetOptions(merge: true));
  }

  @override
  /// Not waited on past a moment (offline it'd hold the button for good);
  /// the invite made next reads it once the write is through.
  Future<void> setPendingMode(PairMode mode, {String? label}) =>
      _written(_updateMe({'pendingMode': mode.name, 'pendingLabel': RelationLabel.validFor(label, mode)}));

  @override
  Future<void> updateMood(Mood mood) async {
    await _updateMe({
      'mood': {'emoji': mood.emoji, 'label': _clip(mood.label, 40), 'updatedAt': FieldValue.serverTimestamp()},
    });
    // Mood history for insights (best effort; the mood itself is saved).
    final pairId = _pairId;
    if (pairId == null) return;
    final n = DateTime.now();
    final date =
        '${n.year.toString().padLeft(4, '0')}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
    try {
      await _db.doc('pairs/$pairId/moods/${_uid}_$date').set({
        'uid': _uid,
        'date': date,
        'emoji': mood.emoji,
        'label': _clip(mood.label, 40),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } on Object catch (e) {
      debugPrint('mood log: $e');
    }
  }

  @override
  Future<void> updateStatus(StatusText status) => _updateMe({
    'status': {'text': _clip(status.text, 80), 'updatedAt': FieldValue.serverTimestamp()},
  });

  @override
  Future<void> setAgeConfirmed({required bool confirmed}) => _updateMe({'ageConfirmed18': confirmed});

  @override
  Future<void> updateNotificationPrefs(NotificationPrefs prefs) => _updateMe({'notificationPrefs': prefs.toJson()});

  @override
  Future<void> updateNotificationPreview(NotificationPreview preview) async {
    if (useFirebaseEmulator) return; // The local emulator has no FCM delivery.
    if (currentUid == null) throw const CloserException('Please sign in first.');
    // Getting a token never opens the notification permission prompt.
    // ignore: deprecated_member_use
    final token = await FirebaseMessaging.instance.getToken();
    if (token == null) throw StateError('Notification token unavailable');
    await _registerToken(token, preview: preview);
  }

  Future<void> _updateMe(Map<String, Object?> data) => _db.doc('users/$_uid').set(data, SetOptions(merge: true));

  // --------------------------------------------------------------- pairing

  @override
  Future<Invite> createInvite(PairMode mode) async {
    final data = await _call('createInvite', {'mode': mode.name});
    return Invite.fromJson(data['code'] as String, data);
  }

  @override
  Future<void> acceptInvite(String code) async {
    final data = await _call('acceptInvite', {'code': code});
    _pairId = data['pairId'] as String? ?? _pairId;
  }

  @override
  Future<void> unpair() async {
    await _call('unpair', {});
    _pairId = null;
  }

  @override
  Future<void> deleteAccount() async {
    // Stop watching the profile first: once the server deletes it, the user
    // stream would see it missing and recreate it for the still signed-in
    // user (the ID token stays valid for up to an hour).
    _deletingAccount = true;
    await _userSub?.cancel();
    _userSub = null;
    try {
      await _call('deleteAccount', {}, timeout: _longCall);
    } on Object {
      _deletingAccount = false;
      _onAuthChanged(_auth.currentUser);
      rethrow;
    }
    _pairId = null;
    // The server already removed devices/{uid}: don't call registerFcmToken
    // from signOut, it would write the doc back.
    _fcmToken = null;
    try {
      // The Auth user is deleted server-side; clear local session state.
      await _signOut(unregister: false);
    } finally {
      _deletingAccount = false;
    }
  }

  @override
  Future<String> exportMemories({String? pairId}) async {
    final data = await _call('exportMemories', {'pairId': ?pairId}, timeout: _longCall);
    return data['url'] as String;
  }

  @override
  Future<({String pairId, String partnerName, bool partnerDeleted, DateTime until})?> recentPair() async {
    final p = (await _call('recentPair', {}))['pair'];
    if (p is! Map) return null;
    return (
      pairId: p['pairId'] as String,
      partnerName: p['partnerName'] as String? ?? 'Your person',
      partnerDeleted: p['partnerDeleted'] == true,
      until: DateTime.fromMillisecondsSinceEpoch((p['until'] as num).toInt()),
    );
  }

  @override
  Stream<Pair?> watchPair(String pairId) => _db
      .doc('pairs/$pairId')
      .snapshots()
      .map((s) => s.exists ? Pair.fromJson(s.id, s.data()!) : null)
      .transform(_nullOnPermissionDenied());

  /// Members may edit these pair fields directly (see firestore.rules):
  /// `mode`, `anniversary`, and their own entry in `relationLabels` /
  /// `nicknames`.
  @override
  Future<void> updateRelationship({
    PairMode? mode,
    DateTime? anniversary,
    bool clearAnniversary = false,
    String? label,
    String? nickname,
  }) async {
    final pairId = await _requirePairId();
    final ref = _db.doc('pairs/$pairId');
    await _db.runTransaction((tx) async {
      final snap = await tx.get(ref);
      final pair = Pair.fromJson(snap.id, snap.data() ?? {});
      final newMode = mode ?? pair.mode;
      final update = <String, Object?>{};
      if (mode != null && mode != pair.mode) {
        update['mode'] = mode.name;
        for (final e in pair.relationLabels.entries) {
          if (RelationLabel.validFor(e.value, newMode) == null) {
            update['relationLabels.${e.key}'] = FieldValue.delete();
          }
        }
      }
      if (label != null) {
        final valid = RelationLabel.validFor(label, newMode);
        if (valid == null) {
          throw const CloserException('That label doesn’t match your relationship type');
        }
        update['relationLabels.$_uid'] = valid;
      }
      if (nickname != null) {
        final n = nickname.trim();
        update['nicknames.$_uid'] = n.isEmpty ? FieldValue.delete() : (n.length > 24 ? n.substring(0, 24) : n);
      }
      if (clearAnniversary) {
        update['anniversary'] = FieldValue.delete();
        update['anniversaryKey'] = FieldValue.delete();
      } else if (anniversary != null) {
        if (anniversary.isAfter(DateTime.now())) {
          throw const CloserException('Pick a date in the past');
        }
        update['anniversary'] = Timestamp.fromDate(DateTime(anniversary.year, anniversary.month, anniversary.day));
        update['anniversaryKey'] = dayKey(anniversary);
      }
      if (update.isNotEmpty) tx.update(ref, update);
    });
  }

  /// `lastMetAt` is a member-writable pair field (see firestore.rules).
  @override
  Future<void> setLastMet(DateTime when) async {
    if (when.isAfter(DateTime.now().add(const Duration(minutes: 5)))) {
      throw const CloserException('Pick a time that already happened');
    }
    final pairId = await _requirePairId();
    final now = DateTime.now();
    await _db.doc('pairs/$pairId').update({
      // Rules require lastMetAt <= request.time; clamp clock skew.
      'lastMetAt': Timestamp.fromDate(when.isAfter(now) ? now : when),
    });
  }

  // ----------------------------------------------------------------- items

  @override
  Future<Item> sendItem(SendRequest request) async {
    final uid = _uid;
    final pairId = await _requirePairId();
    final itemId = _db.collection('pairs/$pairId/items').doc().id;
    Future<Never> queue() async {
      await _queue.add(itemId: itemId, pairId: pairId, uid: uid, request: request);
      _scheduleRetry();
      throw const SendQueuedException();
    }

    if (!await _online()) await queue();
    try {
      return await _deliver(pairId, itemId, request);
    } on Object catch (e) {
      if (await _isNetworkError(e)) await queue();
      if (e is FirebaseException && e.plugin == 'firebase_storage') {
        throw const CloserException('Upload failed. Please try again.');
      }
      rethrow;
    }
  }

  /// Uploads the image and creates the item. Safe to repeat with the same
  /// [itemId]: the server returns the existing item.
  Future<Item> _deliver(String pairId, String itemId, SendRequest request) async {
    final ref = _storage.ref('pairs/$pairId/raw/$itemId.jpg');
    // The screens render a PNG, many times the size of the same photo as a
    // JPEG, and it's stored and downloaded for as long as the pair keeps it.
    var file = request.imagePath;
    try {
      file = await _shrinkPhoto(itemId, request.imagePath);
    } on Object catch (e) {
      debugPrint('item photo: $e'); // Goes up as it is.
    }
    try {
      await ref.putFile(File(file), SettableMetadata(contentType: _contentType(file)));
    } on FirebaseException catch (e) {
      // A retry after the upload went through but sendItem didn't: the rules
      // don't allow overwriting, and the file being there means it's done.
      if (e.code != 'unauthorized' || !await _storedAlready(ref)) rethrow;
    } finally {
      if (file != request.imagePath) unawaited(_deleteQuietly(file));
    }
    final data = await _call('sendItem', {
      'pairId': pairId,
      'itemId': itemId,
      'type': request.type.name,
      'caption': _clip(request.caption, Item.maxCaption),
      'text': request.text,
      'noteStyle': request.noteStyle?.toJson(),
      'geo': request.geo?.toJson(),
      'saveToMemories': request.saveToMemories,
      'secret': request.secret,
    });
    return Item.fromJson(data['id'] as String? ?? itemId, data);
  }

  @override
  Stream<int> watchQueuedSends() => _forCurrentUser(_queue.watchCount);

  @override
  Stream<({int minBuild, String? updateUrl})> watchMinBuild() => _forCurrentUser((uid) {
    // content/ is readable once signed in.
    if (uid == null) return Stream.value((minBuild: 0, updateUrl: null));
    return _db
        .collection('content')
        .doc('app')
        .snapshots()
        .map((d) {
          final data = d.data() ?? const <String, dynamic>{};
          final url = data['updateUrl'];
          return (minBuild: (data['minBuild'] as num?)?.toInt() ?? 0, updateUrl: url is String ? url : null);
        })
        // Never block the app over this.
        .handleError((Object e) => debugPrint('minBuild: $e'));
  });

  @override
  Stream<List<FailedSend>> watchFailedSends() => _forCurrentUser(_queue.watchFailed);

  @override
  Stream<List<QueuedChat>> watchQueuedChat() => _forCurrentUser((uid) => _queue.watchChat(uid, _pairId));

  @override
  Future<void> discardQueuedChat(String id) async {
    await _queue.remove(id);
    // Its "uploading" stand-in in the chat goes too.
    await discardAnnounced(id);
  }

  @override
  Future<void> retryQueuedChat(String id) async {
    await _queue.clearFailed(id);
    unawaited(_flushQueue());
  }

  @override
  Future<void> dismissFailedSends() async {
    final uid = currentUid;
    if (uid != null) await _queue.dismissFailed(uid);
  }

  /// [watch] for whoever is signed in, switching on sign-in/out (asyncExpand
  /// would wait forever for the previous user's never-ending stream).
  Stream<T> _forCurrentUser<T>(Stream<T> Function(String? uid) watch) {
    StreamSubscription<User?>? auth;
    StreamSubscription<T>? inner;
    late final StreamController<T> out;
    out = StreamController<T>(
      onListen: () {
        auth = _auth.authStateChanges().listen((u) {
          unawaited(inner?.cancel());
          inner = watch(u?.uid).listen(out.add, onError: out.addError);
        }, onError: out.addError);
      },
      onCancel: () async {
        await inner?.cancel();
        await auth?.cancel();
      },
    );
    return out.stream;
  }

  /// A short reason for a send that can't ever go out.
  static String _failureReason(Object err) => switch (err) {
    LimitReachedException(:final message) => message,
    CloserException(:final message) => message,
    _ => 'Something went wrong.',
  };

  bool _flushAgain = false;

  /// Sends the queued items in order. Stops at the first network failure (and
  /// tries again later); drops items that fail for good (limit, unpaired).
  Future<void> _flushQueue() {
    // One flush at a time. Cleared after completion (not in a `finally`
    // inside the body: a body that returns before its first await would
    // clear it before it was set, leaving a finished future stuck here).
    final running = _flushing;
    if (running != null) {
      // It works from a list read before this call: go round once more
      // after it (a retry tapped now was still marked failed in that list).
      _flushAgain = true;
      return running;
    }
    final flush = _flushOnce();
    _flushing = flush;
    unawaited(
      flush.whenComplete(() {
        if (identical(_flushing, flush)) _flushing = null;
        if (_flushAgain) {
          _flushAgain = false;
          unawaited(_flushQueue());
        }
      }),
    );
    return flush;
  }

  Future<void> _flushOnce() async {
    final uid = currentUid;
    if (uid == null || !await _online()) return;
    // The other engine (app or chat head) is sending it: look again later.
    if (!await _queue.takeLease()) return _scheduleRetry();
    try {
      await _flushHeld(uid);
    } finally {
      await _queue.releaseLease();
    }
  }

  Future<void> _flushHeld(String uid) async {
    var retryLater = false;
    for (final e in await _queue.items()) {
      if (!await _queue.takeLease()) return _scheduleRetry(); // renewed per send
      if (e.uid != uid || _sending.contains(e.itemId) || e.failedReason != null) continue;
      try {
        switch (e.kind) {
          case QueuedKind.item:
            await _deliver(e.pairId, e.itemId, e.request!);
          case QueuedKind.chat:
            // Written in a chat that ended (paired with someone else since):
            // it can never go out, and that chat isn't shown any more.
            final current = _pairId;
            if (current != null && current != e.pairId) {
              debugPrint('Offline queue: dropping ${e.itemId} from an earlier pair');
              await _queue.remove(e.itemId);
              continue;
            }
            await _deliverChat(e.pairId, e.itemId, e.chatDraft, stillWanted: () => _queue.has(e.itemId));
          case QueuedKind.tap:
            // sendTap goes to the caller's current pair: skip a stale one.
            if (await _requirePairId() != e.pairId) {
              throw const CloserException('Paired with someone else since.');
            }
            await _sendQueuedTap(e.tapKind);
        }
        _hiccups.remove(e.itemId);
        await _queue.remove(e.itemId);
        debugPrint('Offline queue: sent ${e.kind.name} ${e.itemId}');
      } on Object catch (err) {
        // Thrown away by the user meanwhile (its file is gone too): nothing
        // to retry or report.
        if (e.kind == QueuedKind.chat && !await _queue.has(e.itemId)) continue;
        if (await _isNetworkError(err)) {
          debugPrint('Offline queue: still offline ($err), retrying in a minute');
          _scheduleRetry();
          return;
        }
        // The server or a flaky line stumbled: try again in a while (a few
        // times) instead of throwing the photo or note away for good.
        if (_isHiccup(err)) {
          final tries = (_hiccups[e.itemId] ?? 0) + 1;
          if (tries < _maxHiccups) {
            _hiccups[e.itemId] = tries;
            debugPrint('Offline queue: ${e.itemId} hiccup ($err), try $tries');
            retryLater = true;
            continue;
          }
        }
        _hiccups.remove(e.itemId);
        // A chat send stays in the chat, marked failed ("Tap to retry").
        if (e.kind == QueuedKind.chat) {
          debugPrint('Offline queue: ${e.itemId} failed: $err');
          await _queue.markFailed(e.itemId, _failureReason(err));
          _takeBackStandIn(e.pairId, e.itemId);
          continue;
        }
        // Limit reached, unpaired, image rejected: it can't ever go out.
        // Drop it and tell the user why (Home shows it until dismissed).
        debugPrint('Offline queue: dropping ${e.itemId}: $err');
        await _queue.fail(e, _failureReason(err));
      }
    }
    if (retryLater) return _scheduleRetry();
    // Online and the queue gone through: clear up uploads left behind.
    await _sweepStrandedUploads(uid);
  }

  /// Queued sends the server stumbled on, and how many times (this run).
  final _hiccups = <String, int>{};
  static const _maxHiccups = 5;

  static bool _isHiccup(Object e) =>
      e is ServerHiccupException ||
      (e is FirebaseException && const {'internal', 'unknown', 'aborted', 'deadline-exceeded'}.contains(e.code));

  /// Taps queued offline go out one after another: the server's few-second
  /// gap between taps would refuse all but the first, so wait it out.
  Future<void> _sendQueuedTap(String? kind) async {
    for (var i = 0; ; i++) {
      try {
        await _call('sendTap', {'kind': kind});
        return;
      } on TapCooldownException catch (c) {
        if (i >= 2) rethrow;
        await Future<void>.delayed(c.retryAfter + const Duration(milliseconds: 500));
      }
    }
  }

  void _scheduleRetry() {
    _retryTimer?.cancel();
    _retryTimer = Timer(const Duration(minutes: 1), () => unawaited(_flushQueue()));
  }

  static bool _isOnline(List<ConnectivityResult> r) => r.any((c) => c != ConnectivityResult.none);

  Future<bool> _online() async {
    try {
      return _isOnline(await Connectivity().checkConnectivity());
    } on Object catch (_) {
      return true; // can't tell: try the network
    }
  }

  /// Waits for a Firestore write, but not past a moment: the phone applies
  /// it at once and sends it when it can, while its future only ends when
  /// the server confirms. Offline, waiting kept a Save button spinning
  /// until the user gave up and made it again (twice, once back online).
  /// A refusal that comes quickly still throws.
  Future<void> _written(Future<Object?> write) async {
    var done = false;
    final w = write.whenComplete(() => done = true);
    await Future.any([w, Future<void>.delayed(const Duration(seconds: 3))]);
    if (!done) unawaited(w.then<void>((_) {}, onError: (Object e) => debugPrint('write after leaving: $e')));
  }

  /// Photos and sealed letters need the server: say so at once offline
  /// instead of an upload that retries for minutes.
  Future<void> _needOnline() async {
    if (!await _online()) {
      throw const NetworkException('You’re offline. Try again once you’re connected.');
    }
  }

  Future<bool> _isNetworkError(Object e) async {
    if (e is NetworkException || e is SocketException || e is TimeoutException) return true;
    if (e is FirebaseException) {
      if (e.code == 'retry-limit-exceeded' || e.code == 'unavailable') return true;
      return !await _online();
    }
    return false;
  }

  @override
  Stream<List<Item>> watchItems(String pairId, {int limit = 200}) => _db
      .collection('pairs/$pairId/items')
      .orderBy('createdAt', descending: true)
      .limit(limit)
      .snapshots()
      .map((q) => q.docs.map((d) => Item.fromJson(d.id, d.data())).toList());

  @override
  Future<Item?> firstItem(String pairId) async {
    final q = await _db.collection('pairs/$pairId/items').orderBy('createdAt').limit(1).get();
    return q.docs.isEmpty ? null : Item.fromJson(q.docs.first.id, q.docs.first.data());
  }

  @override
  Future<List<Item>> itemsBetween(String pairId, DateTime from, DateTime to, {int limit = 10}) async {
    final q = await _db
        .collection('pairs/$pairId/items')
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(from))
        .where('createdAt', isLessThan: Timestamp.fromDate(to))
        .orderBy('createdAt')
        .limit(limit)
        .get();
    return [for (final d in q.docs) Item.fromJson(d.id, d.data())];
  }

  @override
  Stream<Item?> watchItem(String pairId, String itemId) => _db
      .doc('pairs/$pairId/items/$itemId')
      .snapshots()
      .map((d) => d.data() == null ? null : Item.fromJson(d.id, d.data()!));

  /// Reads the caller's latest usage doc (`usage/{uid}_{date}`); it carries
  /// `expiresAt` = next local midnight in the pair's timezone, so the app
  /// never has to compute the server's day boundary.
  @override
  Stream<SendsToday> watchSendsToday() {
    final uid = currentUid;
    if (uid == null) return Stream.value((used: 0, resetsAt: null, bonusUsed: false));
    return _db
        .collection('usage')
        .where('uid', isEqualTo: uid)
        .orderBy('expiresAt', descending: true)
        .limit(1)
        .snapshots()
        .map((q) {
          if (q.docs.isEmpty) return (used: 0, resetsAt: null, bonusUsed: false);
          final d = q.docs.first.data();
          final expires = d['expiresAt'];
          final sends = (d['sends'] as num?)?.toInt() ?? 0;
          final bonus = (d['bonusSends'] as num?)?.toInt() ?? 0;
          final ends = expires is Timestamp ? expires.toDate() : null;
          // An old day's doc (nothing sent yet today) says nothing about today.
          final today = ends == null || ends.isAfter(DateTime.now());
          return (
            used: sends - bonus,
            resetsAt: ends,
            bonusUsed: today && ((d['rewardedGrants'] as num?)?.toInt() ?? 0) >= FreeLimits.rewardedGrantsPerDay,
          );
        });
  }

  @override
  Future<void> grantRewardedSends() async {
    await _call('grantRewardedSends', {});
  }

  Future<void> _recheckImage(String ref, String saved) async {
    try {
      final url = await _storage.ref(ref).getDownloadURL();
      if (url != saved) await _savedUrls.put(ref, url);
    } on FirebaseException catch (e) {
      if (e.code == 'object-not-found') await _savedUrls.forget(ref);
    } on Object catch (_) {
      // Offline: the saved address stays.
    }
  }

  @override
  Future<String?> resolveImage(String? ref) {
    if (ref == null || ref.isEmpty) return Future.syncValue(null);
    if (ref.startsWith('http://') || ref.startsWith('https://')) {
      return Future.syncValue(emulatorStorageUrl(ref));
    }
    if (File(ref).isAbsolute && File(ref).existsSync()) return Future.syncValue(ref);
    return _urlCache.putIfAbsent(ref, () async {
      // Looked up before (this or an earlier run): no network needed, and
      // the image cache has the photo under this address if it was shown.
      // Checked again in the background: an address that changed (or a
      // file that's gone) is right from the next start.
      final saved = await _savedUrls.get(ref);
      if (saved != null) {
        unawaited(_recheckImage(ref, saved));
        return saved;
      }
      try {
        final url = await _storage.ref(ref).getDownloadURL();
        unawaited(_savedUrls.put(ref, url));
        return url;
      } on Object catch (e) {
        debugPrint('resolveImage($ref) failed: $e');
        // Gone for good: don't keep an address that leads nowhere.
        if (e is FirebaseException && e.code == 'object-not-found') unawaited(_savedUrls.forget(ref));
        unawaited(Future<void>(() => _urlCache.remove(ref)));
        return null;
      }
    });
  }

  @override
  Future<void> reactToItem(String itemId, String? emoji) async {
    await _call('reactItem', {'itemId': itemId, 'emoji': emoji});
  }

  @override
  Future<void> revealSecret(String itemId) async {
    await _call('revealAdmirer', {'itemId': itemId});
  }

  @override
  Future<void> deleteItem(String itemId) async {
    await _call('deleteItem', {'itemId': itemId});
  }

  // ------------------------------------------------------------------ taps

  @override
  Future<void> sendTap({String kind = 'heart'}) async {
    final uid = _uid;
    Future<Never> queue() async {
      final pairId = await _requirePairId();
      final tapId = _db.collection('pairs/$pairId/taps').doc().id;
      await _queue.addTap(tapId: tapId, pairId: pairId, uid: uid, tapKind: kind);
      _scheduleRetry();
      throw const SendQueuedException();
    }

    if (!await _online()) await queue();
    try {
      await _call('sendTap', {'kind': kind});
    } on Object catch (e) {
      if (await _isNetworkError(e)) await queue();
      rethrow;
    }
  }

  @override
  Stream<Tap?> watchLatestTap(String pairId) => _db
      .collection('pairs/$pairId/taps')
      .orderBy('createdAt', descending: true)
      .limit(1)
      .snapshots()
      .map((q) => q.docs.isEmpty ? null : Tap.fromJson(q.docs.first.id, q.docs.first.data()));

  // ------------------------------------------------------------ miss meter

  /// Recent days (doc id = the pair-local date) plus the caller's private
  /// value for each, from `missMeters/{date}/private/{uid}`.
  @override
  Stream<List<MissMeter>> watchMissMeters(String pairId) {
    late StreamController<List<MissMeter>> controller;
    StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? listSub;
    final privateSubs = <String, StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>>{};
    final mine = <String, int?>{};
    var days = <MissMeter>[];

    void emit() {
      if (controller.isClosed) return;
      controller.add([for (final d in days) d.withMyValue(mine[d.date])]);
    }

    controller = StreamController<List<MissMeter>>(
      onListen: () {
        listSub = _db
            .collection('pairs/$pairId/missMeters')
            .orderBy('date', descending: true)
            .limit(30)
            .snapshots()
            .listen(
              (q) {
                days = q.docs.map((d) => MissMeter.fromJson(d.id, d.data())).toList();
                final uid = currentUid;
                // Only today's (newest) value can still be hidden from the
                // partner; older days carry both values once revealed.
                if (uid != null && days.isNotEmpty) {
                  final latest = days.first.date;
                  if (!privateSubs.containsKey(latest)) {
                    privateSubs[latest] = _db.doc('pairs/$pairId/missMeters/$latest/private/$uid').snapshots().listen((
                      a,
                    ) {
                      mine[latest] = (a.data()?['value'] as num?)?.toInt();
                      emit();
                    }, onError: (Object e) => debugPrint('miss meter private: $e'));
                  }
                }
                emit();
              },
              onError: (Object e, StackTrace st) {
                if (_isPermissionDenied(e)) {
                  days = [];
                  emit();
                } else {
                  controller.addError(e, st);
                }
              },
            );
      },
      onCancel: () async {
        await listSub?.cancel();
        for (final s in privateSubs.values) {
          await s.cancel();
        }
      },
    );
    return controller.stream;
  }

  @override
  Future<void> submitMissMeter(int value) async {
    // No date: the server files it under the pair's day, the one both
    // partners see (todayMissMeterProvider).
    await _call('submitMissMeter', {'value': value.clamp(0, MissMeter.max)});
  }

  // -------------------------------------------------------- daily question

  /// The latest assigned question (the server assigns at 07:00 pair-local
  /// time), merged with the caller's private answer.
  @override
  Stream<DailyQuestion?> watchTodayQuestion(String pairId) {
    late StreamController<DailyQuestion?> controller;
    StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? qSub;
    StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? aSub;
    DailyQuestion? question;
    String? myAnswer;
    String? privateFor;

    void emit() {
      if (controller.isClosed) return;
      controller.add(question?.withMyAnswer(myAnswer));
    }

    controller = StreamController<DailyQuestion?>(
      onListen: () {
        qSub = _db
            .collection('pairs/$pairId/dailyQuestions')
            .orderBy('assignedAt', descending: true)
            .limit(1)
            .snapshots()
            .listen(
              (q) {
                if (q.docs.isEmpty) {
                  question = null;
                  emit();
                  return;
                }
                final doc = q.docs.first;
                question = DailyQuestion.fromJson(doc.id, doc.data());
                _latestQuestionDate = doc.id;
                final uid = currentUid;
                if (uid != null && privateFor != doc.id) {
                  privateFor = doc.id;
                  myAnswer = null;
                  unawaited(aSub?.cancel());
                  aSub = doc.reference.collection('private').doc(uid).snapshots().listen((a) {
                    myAnswer = a.data()?['answer'] as String?;
                    emit();
                  }, onError: (Object e) => debugPrint('private answer: $e'));
                }
                emit();
              },
              onError: (Object e, StackTrace st) {
                if (_isPermissionDenied(e)) {
                  question = null;
                  emit();
                } else {
                  controller.addError(e, st);
                }
              },
            );
      },
      onCancel: () async {
        await qSub?.cancel();
        await aSub?.cancel();
      },
    );
    return controller.stream;
  }

  /// Revealed questions, newest first (includes today's once revealed).
  @override
  Stream<List<DailyQuestion>> watchPastQuestions(String pairId, {int limit = 120}) => _db
      .collection('pairs/$pairId/dailyQuestions')
      .where('revealed', isEqualTo: true)
      .orderBy('assignedAt', descending: true)
      .limit(limit)
      .snapshots()
      .map((q) => q.docs.map((d) => DailyQuestion.fromJson(d.id, d.data())).toList());

  @override
  Future<void> submitAnswer(String text, {DailyQuestion? question}) async {
    final date = question?.date ?? _latestQuestionDate;
    await _call('submitAnswer', {
      'answer': text,
      'date': ?date,
      if (question != null && question.questionId.isNotEmpty) 'questionId': question.questionId,
    });
  }

  @override
  Future<void> setQuestionPack(String packId) async {
    // The function also swaps today's question if nobody has answered it yet.
    try {
      // Capped so a dead connection doesn't keep the picker spinning (a late
      // success just writes the same pack twice).
      await _call('setQuestionPack', {'packId': packId}).timeout(const Duration(seconds: 10));
    } on Object catch (e) {
      if (e is! NetworkException && e is! TimeoutException) rethrow;
      // Offline: save the pick the old way (Firestore queues it until the
      // connection is back), so the new pack starts with the next question.
      // Not awaited: an offline write only completes once it reaches the server.
      final pairId = await _requirePairId();
      unawaited(_db.doc('pairs/$pairId').update({'questionPack': packId}));
    }
  }

  @override
  Future<String> askAdultConfirm() async {
    final r = await _call('askAdultConfirm', {});
    return r['sent'] == true ? 'sent' : (r['reason'] as String? ?? 'recent');
  }

  // ------------------------------------------------------------ countdowns

  @override
  Stream<List<Countdown>> watchCountdowns(String pairId) => _db
      .collection('pairs/$pairId/countdowns')
      .orderBy('date')
      .snapshots()
      .map((q) => q.docs.map((d) => Countdown.fromJson(d.id, d.data())).toList());

  /// Calendar events. The free countdown limit is enforced here (Firestore
  /// rules can't count docs); plain calendar events are unlimited.
  @override
  Future<void> saveCountdown(Countdown countdown) async {
    checkEvent(countdown);
    final pairId = await _requirePairId();
    final col = _db.collection('pairs/$pairId/countdowns');
    final existing = countdown.id.isEmpty ? null : await col.doc(countdown.id).get();
    final wasCountdown = existing != null && existing.exists && (existing.data()?['showAsCountdown'] as bool? ?? true);
    if (countdown.showAsCountdown && !wasCountdown && AppConfig.monetizationEnabled) {
      final pair = await _db.doc('pairs/$pairId').get();
      final premium = Pair.fromJson(pair.id, pair.data() ?? {}).premium.active;
      if (!premium) {
        final count = (await col.where('showAsCountdown', isEqualTo: true).count().get()).count ?? 0;
        if (count >= FreeLimits.countdowns) {
          throw const LimitReachedException('countdowns');
        }
      }
    }
    final ref = countdown.id.isEmpty ? col.doc() : col.doc(countdown.id);
    final d = countdown.date;
    final day = DateTime(d.year, d.month, d.day);
    final moment = countdown.hasTime ? DateTime(d.year, d.month, d.day, d.hour, d.minute) : day;
    // Timed events, and all-day ones reminded at a picked time.
    final remindAt = countdown.nextReminderAt(DateTime.now());
    await _written(
      ref.set({
        'title': _clip(countdown.title, 60),
        'date': Timestamp.fromDate(moment),
        'dateKey':
            '${day.year.toString().padLeft(4, '0')}-'
            '${day.month.toString().padLeft(2, '0')}-'
            '${day.day.toString().padLeft(2, '0')}',
        'emoji': countdown.emoji,
        'repeatsYearly': countdown.repeatsYearly,
        'hasTime': countdown.hasTime,
        'remindMinutesBefore': countdown.remindMinutesBefore.clamp(0, Countdown.maxRemindMinutes),
        'remindDaysBefore': countdown.remindDaysBefore.clamp(0, 60),
        // The minute-level reminder job picks docs up by this instant.
        if (remindAt != null) 'nextRemindAt': Timestamp.fromDate(remindAt),
        'createdBy':
            (existing?.data()?['createdBy'] as String?) ?? (countdown.createdBy.isEmpty ? _uid : countdown.createdBy),
        'updatedAt': FieldValue.serverTimestamp(),
        'category': countdown.category.name,
        'endDate': countdown.endDate == null ? null : Timestamp.fromDate(countdown.endDate!),
        'endDateKey': countdown.endDate == null ? null : dayKey(countdown.endDate!),
        'note': _clip(countdown.note.trim(), Countdown.maxNote),
        'place': _clip(countdown.place.trim(), Countdown.maxPlace),
        'isVirtual': countdown.isVirtual,
        'showAsCountdown': countdown.showAsCountdown,
        'done': countdown.done,
        'ratings': countdown.ratings,
        'alarm': countdown.alarm,
      }),
    );
  }

  @override
  Future<void> rateDate(String eventId, int hearts) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/countdowns/$eventId').update({
      'ratings.$_uid': hearts.clamp(1, 5),
      'done': true,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> setDateGoal(DateGoal? goal) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId').update({'dateGoal': goal?.toJson() ?? FieldValue.delete()});
  }

  // ---------------------------------------------------------------- to-dos

  Stream<List<T>> _watchCol<T>(
    String path,
    T Function(String id, Map<String, dynamic> data) parse, {
    String? orderBy,
    bool descending = false,
    bool newestFirstLimit = false,
  }) {
    Query<Map<String, dynamic>> q = _db.collection(path);
    // Oldest first, but the limit keeps the newest: a long-used list must
    // still show what was just added.
    final flip = newestFirstLimit && orderBy != null && !descending;
    if (orderBy != null) q = q.orderBy(orderBy, descending: descending || flip);
    return q
        .limit(500)
        .snapshots()
        .map((s) {
          final list = s.docs.map((d) => parse(d.id, d.data())).toList();
          return flip ? list.reversed.toList() : list;
        })
        .transform(_emptyOnPermissionDenied());
  }

  @override
  Stream<List<TodoList>> watchTodoLists(String pairId) =>
      _watchCol('pairs/$pairId/todoLists', TodoList.fromJson, orderBy: 'createdAt', newestFirstLimit: true);

  @override
  Future<String> saveTodoList(TodoList list) async {
    if (list.title.trim().isEmpty) throw const CloserException('Name the list');
    final pairId = await _requirePairId();
    final col = _db.collection('pairs/$pairId/todoLists');
    final data = {'title': _clip(list.title.trim(), TodoList.maxTitle), 'emoji': list.emoji};
    if (list.id.isEmpty) {
      final ref = col.doc();
      await _written(ref.set({...data, 'createdBy': _uid, 'createdAt': FieldValue.serverTimestamp()}));
      return ref.id;
    }
    await _written(col.doc(list.id).update(data));
    return list.id;
  }

  @override
  Future<void> deleteTodoList(String id) async {
    final pairId = await _requirePairId();
    final todos = await _db.collection('pairs/$pairId/todos').where('listId', isEqualTo: id).get();
    final batch = _db.batch();
    for (final t in todos.docs) {
      batch.delete(t.reference);
    }
    batch.delete(_db.doc('pairs/$pairId/todoLists/$id'));
    await batch.commit();
  }

  @override
  Stream<List<Todo>> watchTodos(String pairId) =>
      _watchCol('pairs/$pairId/todos', Todo.fromJson, orderBy: 'createdAt', newestFirstLimit: true);

  @override
  Future<void> saveTodo(Todo todo) async {
    checkTodo(todo);
    final pairId = await _requirePairId();
    final col = _db.collection('pairs/$pairId/todos');
    final data = <String, Object?>{
      'listId': todo.listId,
      'text': _clip(todo.text.trim(), Todo.maxText),
      'assignee': todo.assignee,
      'due': todo.due == null ? null : Timestamp.fromDate(todo.due!),
      'dueKey': todo.due == null ? null : dayKey(todo.due!),
    };
    if (todo.id.isEmpty) {
      await _written(
        col.add({
          ...data,
          'doneBy': null,
          'doneAt': null,
          'createdBy': _uid,
          'createdAt': FieldValue.serverTimestamp(),
        }),
      );
    } else {
      await _written(col.doc(todo.id).update(data));
    }
  }

  @override
  Future<void> setTodoDone(String id, {required bool done}) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/todos/$id').update({
      'doneAt': done ? FieldValue.serverTimestamp() : null,
      'doneBy': done ? _uid : null,
    });
  }

  @override
  Future<void> deleteTodo(String id) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/todos/$id').delete();
  }

  // -------------------------------------------------------------- wishlist

  @override
  Stream<List<Wish>> watchWishes(String pairId) =>
      _watchCol('pairs/$pairId/wishes', Wish.fromJson, orderBy: 'createdAt', descending: true);

  @override
  Future<void> saveWish(Wish wish) async {
    checkWish(wish);
    final pairId = await _requirePairId();
    final col = _db.collection('pairs/$pairId/wishes');
    final data = <String, Object?>{
      'title': wish.title.trim(),
      'category': wish.category.name,
      'note': wish.note.trim(),
      'url': wish.url.trim(),
      'price': wish.price.trim(),
      'photoPath': wish.photoPath,
    };
    if (wish.id.isEmpty) {
      await _written(
        col.add({
          ...data,
          'ownerUid': wish.isGift ? _uid : null,
          'doneAt': null,
          'createdBy': _uid,
          'createdAt': FieldValue.serverTimestamp(),
        }),
      );
    } else {
      await _written(col.doc(wish.id).update(data));
    }
  }

  @override
  Future<void> deleteWish(String id) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/wishes/$id').delete();
  }

  @override
  Future<void> setWishDone(String id, {required bool done}) async {
    final pairId = await _requirePairId();
    // The phone's time, not the server's: a server stamp reads as null until
    // it's confirmed, so a wish ticked off offline didn't look ticked.
    await _db.doc('pairs/$pairId/wishes/$id').update({'doneAt': done ? Timestamp.now() : null});
  }

  /// Claims are readable only by whoever made them, so the person who
  /// wished for the gift never sees it was claimed.
  @override
  Stream<Set<String>> watchMyWishClaims(String pairId) {
    final uid = currentUid;
    if (uid == null) return Stream.value(const {});
    return _db
        .collection('pairs/$pairId/wishClaims')
        .where('claimedBy', isEqualTo: uid)
        .snapshots()
        .map((q) => q.docs.map((d) => d.id).toSet())
        .transform(
          StreamTransformer<Set<String>, Set<String>>.fromHandlers(
            handleError: (e, st, sink) => _isPermissionDenied(e) ? sink.add(const {}) : sink.addError(e, st),
          ),
        );
  }

  @override
  Future<void> claimWish(String wishId, {required bool claim}) async {
    final pairId = await _requirePairId();
    final ref = _db.doc('pairs/$pairId/wishClaims/$wishId');
    try {
      if (claim) {
        await ref.set({'claimedBy': _uid, 'claimedAt': FieldValue.serverTimestamp()});
      } else {
        await ref.delete();
      }
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') throw const CloserException('Already taken care of');
      rethrow;
    }
  }

  @override
  Future<void> deleteCountdown(String id) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/countdowns/$id').delete();
  }

  // ----------------------------------------------------------------- media

  /// Photos for capsules, the timeline and the shrine:
  /// `pairs/{pairId}/media/{uid}/{id}.jpg` (see storage.rules).
  @override
  Future<String> uploadPhoto(String localPath) async {
    await _needOnline();
    final pairId = await _requirePairId();
    final id = _db.collection('pairs/$pairId/capsules').doc().id;
    try {
      return await _uploadPhotoAs(pairId, id, localPath);
    } on FirebaseException {
      throw const CloserException('Upload failed. Check your connection.');
    }
  }

  /// Compresses and uploads to `pairs/{pairId}/media/{uid}/{id}.jpg`. A fixed
  /// [id] makes a retry overwrite the same file. Throws [FirebaseException].
  Future<String> _uploadPhotoAs(String pairId, String id, String localPath, {UploadControl? control}) async {
    final file = await _shrinkPhoto(id, localPath);
    final path = 'pairs/$pairId/media/$_uid/$id.jpg';
    try {
      await _put(path, File(file), 'image/jpeg', control);
    } finally {
      if (file != localPath) unawaited(_deleteQuietly(file));
    }
    return path;
  }

  /// Our own temp copies (a shrunk photo or video) once they're uploaded.
  static Future<void> _deleteQuietly(String path) async {
    try {
      await File(path).delete();
    } on Object catch (_) {}
  }

  Future<String> _shrinkPhoto(String id, String localPath) async {
    final tmp = '${(await getTemporaryDirectory()).path}/upload_$id.jpg';
    final out = await FlutterImageCompress.compressAndGetFile(
      localPath,
      tmp,
      minWidth: 1600,
      minHeight: 1600,
      quality: 85,
    );
    return out?.path ?? localPath;
  }

  /// A tiny blurred stand-in for a chat photo (about 1 KB), so the partner
  /// sees its shape and colours at once while the real one loads.
  static Future<PhotoThumb?> _thumbFor(String localPath) async {
    try {
      final bytes = await FlutterImageCompress.compressWithFile(localPath, minWidth: 24, minHeight: 24, quality: 45);
      if (bytes == null) return null;
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final thumb = PhotoThumb(width: frame.image.width, height: frame.image.height, jpeg: bytes);
      frame.image.dispose();
      return thumb.encode().length <= PhotoThumb.maxLength ? thumb : null;
    } on Object catch (e) {
      debugPrint('photo thumb: $e');
      return null;
    }
  }

  /// Uploads [file] to [path], reporting progress (from..to of the whole
  /// send) to [control]; [control] can cancel it.
  Future<void> _put(String path, File file, String contentType, UploadControl? control, {double from = 0}) async {
    if (control?.cancelled ?? false) throw const SendCancelledException();
    final ref = _storage.ref(path);
    final task = ref.putFile(file, SettableMetadata(contentType: contentType));
    control?.onCancel = () => unawaited(task.cancel());
    final sub = task.snapshotEvents.listen((s) {
      if (s.totalBytes > 0) control?.report(from + (1 - from) * s.bytesTransferred / s.totalBytes);
    }, onError: (Object _) {});
    try {
      await task;
    } on FirebaseException catch (e) {
      if (e.code == 'canceled' || (control?.cancelled ?? false)) throw const SendCancelledException();
      // A retry of an upload that already reached the server (its reply was
      // lost, or the app was killed before the queue noted it). The path is
      // this message's alone, and the rules don't allow overwriting: the
      // file being there means it's done.
      if (e.code != 'unauthorized' || !await _storedAlready(ref)) rethrow;
    } finally {
      await sub.cancel();
      control?.onCancel = null;
    }
    if (control?.cancelled ?? false) {
      // Stopped just as it finished: don't leave the file behind.
      unawaited(_deleteStored(path));
      throw const SendCancelledException();
    }
  }

  static Future<bool> _storedAlready(Reference ref) async {
    try {
      await ref.getMetadata();
      return true;
    } on Object catch (_) {
      return false;
    }
  }

  /// An upload whose message won't be written after all.
  Future<void> _deleteStored(String path) async {
    try {
      await _storage.ref(path).delete();
    } on Object catch (e) {
      debugPrint('delete unsent upload: $e');
    }
  }

  // -------------------------------------------------------------- capsules

  @override
  Stream<List<Capsule>> watchCapsules(String pairId) {
    final col = _db.collection('pairs/$pairId/capsules');
    List<Capsule> read(QuerySnapshot<Map<String, dynamic>> q) =>
        q.docs.map((d) => Capsule.fromJson(d.id, d.data())).toList();
    // The newest 500, plus the ones opening latest: a letter sealed long
    // ago for "in a year" mustn't drop out behind hundreds of newer reasons.
    final recent = col.orderBy('createdAt', descending: true).limit(500).snapshots().map(read);
    final later = col.orderBy('unlockAt', descending: true).limit(200).snapshots().map(read);
    late final StreamController<List<Capsule>> out;
    List<Capsule>? a;
    List<Capsule>? b;
    void emit() {
      if (a == null || b == null) return;
      final byId = {for (final c in a!) c.id: c, for (final c in b!) c.id: c};
      out.add(byId.values.toList()..sort((x, y) => y.createdAt.compareTo(x.createdAt)));
    }

    final subs = <StreamSubscription<List<Capsule>>>[];
    out = StreamController<List<Capsule>>(
      onListen: () {
        subs
          ..add(
            recent.listen((v) {
              a = v;
              emit();
            }, onError: out.addError),
          )
          ..add(
            later.listen((v) {
              b = v;
              emit();
            }, onError: out.addError),
          );
      },
      onCancel: () async {
        for (final s in subs) {
          await s.cancel();
        }
      },
    );
    return out.stream.transform(_emptyOnPermissionDenied());
  }

  /// Envelope and content in one batch; the rules check the content against
  /// the envelope with getAfter().
  @override
  Future<void> sendCapsule(Capsule envelope, CapsuleContent content) async {
    // The checks below ask the server; offline they'd spin, then fail.
    await _needOnline();
    final pairId = await _requirePairId();
    final uid = _uid;
    final pairSnap = await _db.doc('pairs/$pairId').get();
    final pair = Pair.fromJson(pairSnap.id, pairSnap.data() ?? {});
    final col = _db.collection('pairs/$pairId/capsules');
    // Sent under this id before (the write went through but the answer was
    // lost): it's there already, and writing again would be refused.
    Future<bool> alreadySent() async {
      final there = await col.doc(envelope.id).get(const GetOptions(source: Source.server));
      return there.exists && there.data()?['authorId'] == uid;
    }

    if (envelope.id.isNotEmpty && await alreadySent()) return;
    var written = 0;
    if (envelope.kind == CapsuleKind.reason) {
      written =
          (await col.where('authorId', isEqualTo: uid).where('kind', isEqualTo: CapsuleKind.reason.name).count().get())
              .count ??
          0;
    }
    checkCapsule(envelope, content, reasonsWritten: written);
    final ref = envelope.id.isEmpty ? col.doc() : col.doc(envelope.id);
    final batch = _db.batch()
      ..set(ref, {
        'kind': envelope.kind.name,
        'authorId': uid,
        'forUid': pair.partnerOf(uid),
        'title': _clip(envelope.title.trim(), Capsule.maxTitle),
        'surpriseType': envelope.surpriseType?.name,
        'createdAt': FieldValue.serverTimestamp(),
        'unlockAt': Timestamp.fromDate(envelope.unlockAt),
        'openedAt': null,
        'notified': false,
      })
      ..set(ref.collection('content').doc('main'), {
        'text': content.text.trim(),
        'photoPath': content.photoPath,
        'giftId': content.giftId,
      });
    try {
      await batch.commit();
    } on FirebaseException catch (e) {
      // An earlier try of the same one, still queued on this phone, got
      // there first.
      if (e.code == 'permission-denied' && envelope.id.isNotEmpty && await alreadySent()) return;
      rethrow;
    }
  }

  @override
  Future<CapsuleContent> openCapsule(Capsule capsule) async {
    final cached = _capsuleCache[capsule.id];
    if (cached != null) return cached;
    final pairId = await _requirePairId();
    try {
      final snap = await _db.doc('pairs/$pairId/capsules/${capsule.id}/content/main').get();
      if (!snap.exists) throw const CloserException('This one is gone');
      return _capsuleCache[capsule.id] = CapsuleContent.fromJson(snap.data()!);
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw const CloserException('Still sealed — no peeking! 🙈');
      }
      rethrow;
    }
  }

  @override
  Future<void> markCapsuleOpened(String capsuleId) async {
    final pairId = await _requirePairId();
    try {
      await _db.doc('pairs/$pairId/capsules/$capsuleId').update({'openedAt': FieldValue.serverTimestamp()});
    } on FirebaseException catch (e) {
      // Already opened, or clock skew around the unlock time: not worth an error.
      debugPrint('markCapsuleOpened: ${e.code}');
    }
  }

  @override
  Future<void> deleteCapsule(String capsuleId) async {
    final pairId = await _requirePairId();
    final ref = _db.doc('pairs/$pairId/capsules/$capsuleId');
    final batch = _db.batch()
      ..delete(ref.collection('content').doc('main'))
      ..delete(ref);
    // A queued reason (one a day): the later ones each move up a day, so
    // the day it held isn't left without one.
    final gone = (await ref.get()).data();
    final at = gone?['unlockAt'];
    if (gone != null &&
        gone['kind'] == CapsuleKind.reason.name &&
        at is Timestamp &&
        at.toDate().isAfter(DateTime.now())) {
      final mine = await _db.collection('pairs/$pairId/capsules').where('authorId', isEqualTo: _uid).get();
      final later = mine.docs.where((d) {
        final u = d.data()['unlockAt'];
        return d.id != capsuleId &&
            d.data()['kind'] == CapsuleKind.reason.name &&
            u is Timestamp &&
            u.compareTo(at) > 0;
      }).toList()..sort((a, b) => (a.data()['unlockAt'] as Timestamp).compareTo(b.data()['unlockAt'] as Timestamp));
      var slot = at;
      for (final d in later) {
        final own = d.data()['unlockAt'] as Timestamp;
        batch.update(d.reference, {'unlockAt': slot});
        slot = own;
      }
    }
    await batch.commit();
    _capsuleCache.remove(capsuleId);
  }

  // -------------------------------------------------------------- timeline

  @override
  Stream<List<TimelineEntry>> watchTimeline(String pairId) => _db
      .collection('pairs/$pairId/timeline')
      .orderBy('date')
      .snapshots()
      .map((q) => q.docs.map((d) => TimelineEntry.fromJson(d.id, d.data())).toList())
      .transform(_emptyOnPermissionDenied());

  @override
  Future<void> saveTimelineEntry(TimelineEntry entry) async {
    checkTimelineEntry(entry);
    final pairId = await _requirePairId();
    final col = _db.collection('pairs/$pairId/timeline');
    final data = <String, Object?>{
      'date': Timestamp.fromDate(entry.date),
      'dateKey': dayKey(entry.date),
      'title': _clip(entry.title.trim(), TimelineEntry.maxTitle),
      'emoji': entry.emoji,
      'note': _clip(entry.note.trim(), TimelineEntry.maxNote),
      'photoPath': entry.photoPath,
      'updatedAt': FieldValue.serverTimestamp(),
    };
    if (entry.id.isEmpty) {
      await _written(col.add({...data, 'createdBy': _uid, 'createdAt': FieldValue.serverTimestamp()}));
    } else {
      await _written(col.doc(entry.id).update(data));
    }
  }

  @override
  Future<void> deleteTimelineEntry(String id) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/timeline/$id').delete();
  }

  // ---------------------------------------------------------------- shrine

  @override
  Stream<Map<String, Shrine>> watchShrines(String pairId) => _db
      .collection('pairs/$pairId/shrines')
      .snapshots()
      .map((q) => {for (final d in q.docs) d.id: Shrine.fromJson(d.id, d.data())})
      .transform(
        StreamTransformer<Map<String, Shrine>, Map<String, Shrine>>.fromHandlers(
          handleError: (e, st, sink) => _isPermissionDenied(e) ? sink.add(const {}) : sink.addError(e, st),
        ),
      );

  @override
  Future<void> updateShrine(Shrine Function(Shrine current) change) async {
    final pairId = await _requirePairId();
    final uid = _uid;
    final ref = _db.doc('pairs/$pairId/shrines/$uid');
    await _db.runTransaction((tx) async {
      final snap = await tx.get(ref);
      final current = snap.exists ? Shrine.fromJson(uid, snap.data() ?? {}) : Shrine(ownerUid: uid);
      final clean = clampShrine(change(current));
      tx.set(ref, {...clean.toJson(), 'updatedAt': FieldValue.serverTimestamp()});
    });
  }

  // ------------------------------------------------------------------ chat

  @override
  Future<int> countActivity(
    String pairId,
    ActivityKind kind, {
    required String uid,
    required DateTime from,
    required DateTime to,
  }) async {
    var q = _db
        .collection('pairs/$pairId/${kind == ActivityKind.chat ? 'messages' : 'items'}')
        .where('senderId', isEqualTo: uid);
    if (kind == ActivityKind.chat) {
      // Index: senderId, deletedAt, type, createdAt (firestore.indexes.json).
      q = q.where('deletedAt', isNull: true).where('type', whereIn: ActivityKind.chatTypes);
    }
    final snap = await q
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(from))
        .where('createdAt', isLessThan: Timestamp.fromDate(to))
        .count()
        .get();
    return snap.count ?? 0;
  }

  @override
  Stream<List<ChatMessage>> watchMessages(String pairId, {int limit = 100}) => _db
      .collection('pairs/$pairId/messages')
      .orderBy('createdAt', descending: true)
      .limit(limit)
      .snapshots(includeMetadataChanges: true)
      .map(
        (q) => q.docs
            .map((d) => ChatMessage.fromJson(d.id, d.data(), pending: d.metadata.hasPendingWrites))
            .toList()
            .reversed
            .toList(),
      )
      .transform(_emptyOnPermissionDenied());

  Query<Map<String, dynamic>> _historyQuery(String pairId) => _db
      .collection('pairs/$pairId/messages')
      .orderBy('createdAt', descending: true)
      .orderBy(FieldPath.documentId, descending: true);

  ChatHistoryCursor? _historyCursor(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final at = doc.data()['createdAt'];
    return at is Timestamp ? ChatHistoryCursor(doc.id, at.seconds, at.nanoseconds) : null;
  }

  @override
  Future<ChatHistoryCursor?> chatHistoryAnchor(String pairId) async {
    final snapshot = await _historyQuery(pairId).limit(1).get();
    return snapshot.docs.isEmpty ? null : _historyCursor(snapshot.docs.first);
  }

  @override
  Stream<ChatHistoryPage> watchChatHistoryPage(
    String pairId, {
    required ChatHistoryCursor anchor,
    ChatHistoryCursor? before,
    int limit = 100,
  }) {
    final cursor = before ?? anchor;
    final values = <Object>[Timestamp(cursor.seconds, cursor.nanoseconds), cursor.id];
    final query = before == null ? _historyQuery(pairId).startAt(values) : _historyQuery(pairId).startAfter(values);
    return query.limit(limit).snapshots(includeMetadataChanges: true).map((snapshot) {
      final last = snapshot.docs.isEmpty ? null : _historyCursor(snapshot.docs.last);
      return ChatHistoryPage(
        messages: [
          for (final doc in snapshot.docs)
            ChatMessage.fromJson(doc.id, doc.data(), pending: doc.metadata.hasPendingWrites),
        ],
        last: last,
        hasMore: snapshot.docs.length == limit && last != null,
        fromCache: snapshot.metadata.isFromCache,
      );
    });
  }

  @override
  Stream<List<ChatMessage>> watchMessagesByIds(String pairId, Set<String> ids) {
    if (ids.isEmpty) return Stream.value(const []);
    final all = ids.toList()..sort();
    final chunks = [for (var i = 0; i < all.length; i += 30) all.sublist(i, min(i + 30, all.length))];
    final values = <int, List<ChatMessage>>{};
    final subscriptions = <StreamSubscription<QuerySnapshot<Map<String, dynamic>>>>[];
    late final StreamController<List<ChatMessage>> output;
    output = StreamController<List<ChatMessage>>(
      onListen: () {
        for (final (index, chunk) in chunks.indexed) {
          subscriptions.add(
            _db
                .collection('pairs/$pairId/messages')
                .where(FieldPath.documentId, whereIn: chunk)
                .snapshots(includeMetadataChanges: true)
                .listen(
                  (snapshot) {
                    values[index] = [
                      for (final doc in snapshot.docs)
                        ChatMessage.fromJson(doc.id, doc.data(), pending: doc.metadata.hasPendingWrites),
                    ];
                    if (!output.isClosed && values.length == chunks.length) {
                      output.add([for (final page in values.values) ...page]);
                    }
                  },
                  onError: (Object error, StackTrace stack) {
                    values.remove(index);
                    if (!output.isClosed) output.addError(error, stack);
                  },
                ),
          );
        }
      },
      onCancel: () async {
        for (final sub in subscriptions) {
          await sub.cancel();
        }
      },
    );
    return output.stream;
  }

  @override
  Stream<Set<String>> watchStarredMessageIds(String pairId) => _forCurrentUser(
    (uid) => uid == null
        ? Stream.value(<String>{})
        : _db
              .collection('users/$uid/chatStars/$pairId/messages')
              .snapshots()
              .map((snapshot) => {for (final doc in snapshot.docs) doc.id}),
  );

  @override
  Future<void> setMessageStarred(String pairId, String messageId, {required bool starred}) async {
    final uid = _uid;
    if (await _requirePairId() != pairId) throw const CloserException('You are no longer in this chat.');
    final star = _db.doc('users/$uid/chatStars/$pairId/messages/$messageId');
    if (!starred) {
      await star.delete();
      return;
    }
    await _db.runTransaction((transaction) async {
      final source = await transaction.get(_db.doc('pairs/$pairId/messages/$messageId'));
      if (!source.exists) throw const CloserException('This message is no longer available.');
      final message = ChatMessage.fromJson(source.id, source.data()!);
      if (message.isDeleted ||
          message.isExpired(DateTime.now()) ||
          message.isEvent ||
          message.isSnap ||
          message.uploading ||
          message.hiddenFor.contains(uid)) {
        throw const CloserException('This message is no longer available.');
      }
      transaction.set(star, {'starredAt': FieldValue.serverTimestamp()});
    });
  }

  /// Messages are written directly (rules-checked) so they appear at once,
  /// even offline; a function notifies the partner.
  @override
  Future<void> sendMessage(ChatDraft draft, {UploadControl? control}) async {
    checkMessage(draft);
    final pairId = await _requirePairId();
    // Announced already (in the chat as "uploading"): fill in that one.
    final messageId = control?.messageId ?? _db.collection('pairs/$pairId/messages').doc().id;
    control?.messageId = messageId;
    if (draft.localPath == null) {
      // Text and events: Firestore keeps the write offline by itself.
      _writeMessage(pairId, messageId, draft, null);
      return;
    }
    // Photos, snaps and voice need an upload first. They go in the queue
    // (a copy on the phone) before anything else, so a send survives the app
    // being closed or killed mid-upload: the next flush finishes it.
    if (control?.cancelled ?? false) {
      // Saved on the phone when it was put in the chat: drop that too.
      _sending.remove(messageId);
      await _queue.remove(messageId);
      throw const SendCancelledException();
    }
    // Marked before it's queued, so a flush running meanwhile never picks it
    // up too (no double upload).
    _sending.add(messageId);
    try {
      // Photos picked together were queued when put in the chat.
      if (!await _queue.has(messageId)) {
        await _queue.addChat(messageId: messageId, pairId: pairId, uid: _uid, draft: draft);
      }
      // ✕ tapped while the file was being copied into the queue.
      if (control?.cancelled ?? false) throw const SendCancelledException();
      if (!await _online()) {
        _scheduleRetry();
        throw const SendQueuedException();
      }
      await _deliverChat(pairId, messageId, draft, control: control);
      await _queue.remove(messageId);
    } on SendQueuedException {
      rethrow;
    } on SendCancelledException {
      await _queue.remove(messageId);
      rethrow;
    } on Object catch (e) {
      if (control?.cancelled ?? false) {
        await _queue.remove(messageId);
        throw const SendCancelledException();
      }
      if (await _isNetworkError(e)) {
        // Stays queued: it goes out by itself once back online.
        _scheduleRetry();
        throw const SendQueuedException();
      }
      // Can't go out as it is: kept on the phone, marked failed, and the
      // chat shows it with "Tap to retry" (even after a restart).
      final reason = e is FirebaseException && e.plugin == 'firebase_storage' ? 'Upload failed' : _failureReason(e);
      await _queue.markFailed(messageId, reason);
      _takeBackStandIn(pairId, messageId);
      throw SendFailedKeptException(reason);
    } finally {
      _sending.remove(messageId);
    }
  }

  /// Chat sends uploading right now from [sendMessage] (the queue holds
  /// them too, in case the app dies).
  final _sending = <String>{};

  /// Uploads the draft's photo or audio under [messageId], then writes the
  /// message. Safe to repeat: same upload path, same message id.
  Future<void> _deliverChat(
    String pairId,
    String messageId,
    ChatDraft draft, {
    UploadControl? control,
    Future<bool> Function()? stillWanted,
  }) async {
    final path = draft.localPath!;
    final media = draft.isImage
        ? await _uploadPhotoAs(pairId, messageId, path, control: control)
        : draft.isVideo
        ? await _uploadVideoAs(pairId, messageId, path, control: control)
        : await _uploadAudioAs(pairId, messageId, path, control: control);
    if (control?.cancelled ?? false) {
      unawaited(_deleteStored(media));
      throw const SendCancelledException();
    }
    // A queued send the user threw away while it was uploading.
    if (stillWanted != null && !await stillWanted()) {
      unawaited(_deleteStored(media));
      debugPrint('Offline queue: $messageId was thrown away while uploading, not sent');
      return;
    }
    // In the chat already as "uploading": fill in its file.
    if (control?.announced ?? false) return _finishMessage(pairId, messageId, draft, media);
    if (stillWanted != null) {
      // From the queue: it may be announced, or the app may have died right
      // after writing it last time (writing again would reset a snap's
      // views, reactions).
      final existing = await _existingMessage(pairId, messageId);
      if (existing != null) {
        if (existing['uploading'] == true) _finishMessage(pairId, messageId, draft, media);
        return;
      }
    }
    // Plain photos get a tiny preview; snaps never (it would show them).
    final thumb = draft.type == MessageType.photo ? await _thumbFor(path) : null;
    _writeMessage(pairId, messageId, draft, media, thumb: thumb);
  }

  Future<Map<String, dynamic>?> _existingMessage(String pairId, String messageId) async {
    try {
      return (await _db.doc('pairs/$pairId/messages/$messageId').get()).data();
    } on Object catch (_) {
      return null;
    }
  }

  @override
  Future<List<String>> announceMessages(List<ChatDraft> drafts) async {
    if (drafts.isEmpty || drafts.any((d) => d.localPath == null)) return const [];
    final pairId = await _requirePairId();
    final col = _db.collection('pairs/$pairId/messages');
    final ids = [for (final _ in drafts) col.doc().id];
    // The blurred previews make the partner's grid look like the photos
    // straight away.
    final thumbs = await Future.wait([
      for (final d in drafts)
        if (d.type == MessageType.photo) _thumbFor(d.localPath!) else Future<PhotoThumb?>.value(),
    ]);
    // One write: photos picked together arrive together (one grid).
    final batch = _db.batch();
    for (var i = 0; i < drafts.length; i++) {
      batch.set(col.doc(ids[i]), _messageData(drafts[i], null, thumb: thumbs[i], uploading: true));
    }
    _announced.addAll(ids);
    // Not "read" here: the chat marks what was on screen itself.
    batch.set(_db.doc('pairs/$pairId/chatState/$_uid'), {
      'typingUntil': null,
      'typingAt': null,
    }, SetOptions(merge: true));
    unawaited(batch.commit().catchError((Object e) => debugPrint('announceMessages: $e')));
    // All of them saved on the phone now, not each one only when its turn
    // to upload comes: if the app is killed during the second of ten, the
    // other eight still go out on the next flush. Held from a flush while
    // this run sends them one by one.
    final uid = _uid;
    for (var i = 0; i < drafts.length; i++) {
      _sending.add(ids[i]);
      try {
        await _queue.addChat(messageId: ids[i], pairId: pairId, uid: uid, draft: drafts[i]);
      } on Object catch (e) {
        _sending.remove(ids[i]);
        debugPrint('announceMessages queue: $e');
      }
    }
    return ids;
  }

  /// Announced in this run and still on their way (their sends know them).
  final _announced = <String>{};
  Timer? _sweepTimer;

  /// Your "uploading" messages nothing will fill in anymore: the app was
  /// closed or killed before their upload started (photos of an album wait
  /// their turn), so there's no copy on the phone to send. Taken back, so
  /// they don't say "Sending…" forever in your partner's chat. Ones saved in
  /// the queue, or sent in this run, are left alone.
  Future<void> _sweepStrandedUploads(String uid) async {
    final pairId = _pairId;
    if (pairId == null) return;
    try {
      final q = await _db
          .collection('pairs/$pairId/messages')
          .where('senderId', isEqualTo: uid)
          .where('uploading', isEqualTo: true)
          .get();
      if (q.docs.isEmpty) return;
      final queued = {for (final e in await _queue.items()) e.itemId};
      // Just put in the chat: its send may not have reached the queue yet.
      final recent = DateTime.now().subtract(const Duration(minutes: 2));
      var lookAgain = false;
      for (final d in q.docs) {
        if (_announced.contains(d.id) || queued.contains(d.id) || _sending.contains(d.id)) continue;
        final m = ChatMessage.fromJson(d.id, d.data());
        if (d.metadata.hasPendingWrites || m.createdAt.isAfter(recent)) {
          lookAgain = true;
          continue;
        }
        debugPrint('Taking back stranded upload ${d.id}');
        unawaited(d.reference.delete().catchError((Object e) => debugPrint('stranded upload ${d.id}: $e')));
      }
      // Too new to judge yet: look again once it isn't.
      if (lookAgain) {
        _sweepTimer?.cancel();
        _sweepTimer = Timer(const Duration(minutes: 2, seconds: 30), () => unawaited(_sweepStrandedUploads(uid)));
      }
    } on Object catch (e) {
      debugPrint('sweep stranded uploads: $e');
    }
  }

  /// A send that failed for good but stays on this phone ("Tap to retry"):
  /// its "Sending…" stand-in leaves the partner's chat meanwhile. A retry
  /// writes the whole message again (see _deliverChat).
  void _takeBackStandIn(String pairId, String messageId) {
    _announced.remove(messageId);
    unawaited(
      _db
          .doc('pairs/$pairId/messages/$messageId')
          .delete()
          .catchError((Object e) => debugPrint('take back stand-in: $e')),
    );
  }

  @override
  Future<void> discardAnnounced(String messageId) async {
    _announced.remove(messageId);
    _sending.remove(messageId);
    await _queue.remove(messageId);
    final pairId = _pairId;
    if (pairId == null) return;
    // Only an "uploading" one of yours can go (the rules check it).
    unawaited(
      _db
          .doc('pairs/$pairId/messages/$messageId')
          .delete()
          .catchError((Object e) => debugPrint('discardAnnounced: $e')),
    );
  }

  /// Fills in the file of an announced message: it opens for the partner.
  void _finishMessage(String pairId, String messageId, ChatDraft draft, String media) {
    _announced.remove(messageId);
    final ref = _db.doc('pairs/$pairId/messages/$messageId');
    unawaited(
      ref.update({'mediaPath': media, 'uploading': FieldValue.delete()}).catchError((Object e) async {
        // Gone meanwhile (taken back, or never written): send it whole.
        debugPrint('finish message $messageId: $e');
        if (await _existingMessage(pairId, messageId) == null) {
          final thumb = draft.type == MessageType.photo ? await _thumbFor(draft.localPath!) : null;
          _writeMessage(pairId, messageId, draft, media, thumb: thumb);
        }
      }),
    );
  }

  Map<String, dynamic> _messageData(ChatDraft draft, String? media, {PhotoThumb? thumb, bool uploading = false}) => {
    'senderId': _uid,
    'type': draft.type.name,
    'text': _clip(draft.text.trim(), ChatMessage.maxText),
    'mediaPath': media,
    'durationMs': draft.durationMs,
    'replyTo': draft.replyTo?.toJson(),
    'reactions': <String, String>{},
    'deletedAt': null,
    'viewLimit': draft.type == MessageType.snap ? draft.viewLimit : 0,
    'views': 0,
    'event': draft.event?.name,
    'ttl': (draft.ttl ?? ChatTtl.fallback).name,
    'createdAt': FieldValue.serverTimestamp(),
    'thumb': ?thumb?.encode(),
    // Photos picked together show as one grid (see ChatMessage.album).
    if (draft.type == MessageType.photo) 'album': ?draft.album,
    if (uploading) 'uploading': true,
  };

  void _writeMessage(String pairId, String messageId, ChatDraft draft, String? media, {PhotoThumb? thumb}) {
    final ref = _db.doc('pairs/$pairId/messages/$messageId');
    final batch = _db.batch()
      ..set(ref, _messageData(draft, media, thumb: thumb))
      ..set(_db.doc('pairs/$pairId/chatState/$_uid'), {'typingUntil': null, 'typingAt': null}, SetOptions(merge: true));
    // Don't wait for the server: the local write shows the message now.
    unawaited(batch.commit().catchError((Object e) => debugPrint('sendMessage: $e')));
  }

  @override
  Future<void> reactToMessage(String messageId, String? emoji) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/messages/$messageId').update({'reactions.$_uid': emoji ?? FieldValue.delete()});
  }

  @override
  Future<void> deleteMessage(ChatMessage message) async {
    final pairId = await _requirePairId();
    // A plain update (not a transaction) so it still works offline.
    await _db.doc('pairs/$pairId/messages/${message.id}').update({
      'text': '',
      'mediaPath': null,
      // The blurred preview would still hint at the deleted photo.
      'thumb': FieldValue.delete(),
      'deletedAt': FieldValue.serverTimestamp(),
      // A deleted message has nothing to keep: it goes back on its old
      // schedule instead of sitting there forever.
      if (message.isSaved) ...{
        'ttl': message.savedFrom?.name ?? ChatTtl.never.name,
        'saved': FieldValue.delete(),
        'savedBy': FieldValue.delete(),
        'savedFrom': FieldValue.delete(),
      },
    });
  }

  @override
  Future<void> hideMessage(String messageId, {required bool hidden}) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/messages/$messageId').update({
      'hiddenFor': hidden ? FieldValue.arrayUnion([_uid]) : FieldValue.arrayRemove([_uid]),
    });
  }

  @override
  Future<void> setMessageSaved(ChatMessage message, {required bool saved}) async {
    if (!message.canSave || message.isSaved == saved) return;
    final pairId = await _requirePairId();
    final ref = _db.doc('pairs/$pairId/messages/${message.id}');
    await ref.update(
      saved
          ? {
              'ttl': ChatTtl.never.name,
              'saved': true,
              'savedBy': _uid,
              'savedFrom': message.ttl?.name ?? ChatTtl.never.name,
            }
          : {
              'ttl': message.savedFrom?.name ?? ChatTtl.never.name,
              // The disappearing time starts again from now.
              'unsavedAt': FieldValue.serverTimestamp(),
              'saved': FieldValue.delete(),
              'savedBy': FieldValue.delete(),
              'savedFrom': FieldValue.delete(),
            },
    );
  }

  @override
  Future<void> openSnap(String messageId) async {
    final pairId = await _requirePairId();
    final ref = _db.doc('pairs/$pairId/messages/$messageId');
    // The chat has it on the phone already: checked there, so it opens at
    // once (the server only if it isn't).
    DocumentSnapshot<Map<String, dynamic>> snap;
    try {
      snap = await ref.get(const GetOptions(source: Source.cache));
    } on Object catch (_) {
      snap = await ref.get();
    }
    final m = ChatMessage.fromJson(snap.id, snap.data() ?? const {});
    if (!m.isSnap || m.senderId == _uid) return;
    if (m.uploading) throw const CloserException('Still on its way. Try again in a moment.');
    if (m.snapUsedUp) throw const CloserException('This snap has already been opened');
    // Counted on the phone straight away (offline too, so it can't be
    // replayed), sent to the server as soon as it can be. The rules allow one
    // view at a time, up to the limit.
    unawaited(ref.update({'views': FieldValue.increment(1)}).catchError((Object e) => debugPrint('openSnap: $e')));
  }

  @override
  Future<void> markVoicePlayed(String messageId) async {
    final pairId = _pairId;
    if (pairId == null) return;
    unawaited(
      _db
          .doc('pairs/$pairId/messages/$messageId')
          .update({'played': true})
          .catchError((Object e) => debugPrint('markVoicePlayed: $e')),
    );
  }

  @override
  Future<void> sendChatEvent(ChatEvent event, {ReplyRef? about, ChatTtl? ttl, String text = ''}) async {
    final pairId = _pairId;
    if (currentUid == null || pairId == null) return;
    await _db.collection('pairs/$pairId/messages').add({
      'senderId': _uid,
      'type': MessageType.event.name,
      'text': text,
      'mediaPath': null,
      'durationMs': 0,
      'replyTo': about?.toJson(),
      'reactions': <String, String>{},
      'deletedAt': null,
      'viewLimit': 0,
      'views': 0,
      'event': event.name,
      'ttl': (ttl ?? ChatTtl.fallback).name,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> setChatTtl(ChatTtl ttl) async {
    final pairId = await _requirePairId();
    final ref = _db.doc('pairs/$pairId');
    final pair = Pair.fromJson(pairId, (await ref.get()).data() ?? const {});
    // Whoever set it last owns it; the partner has to ask them.
    if (!pair.canChangeChatTtl(_uid)) throw const CloserException(ChatTtl.lockedMessage);
    try {
      await ref.update({'chatTtl': ttl.name, 'chatTtlBy': _uid});
    } on Object catch (e) {
      // Both set it at the same moment and the partner got there first.
      if (_isPermissionDenied(e)) throw const CloserException(ChatTtl.lockedMessage);
      rethrow;
    }
    await sendChatEvent(ChatEvent.ttl, ttl: ttl, text: ttl.name);
  }

  @override
  Future<void> requestChatTtl(ChatTtl ttl) async {
    final pairId = await _requirePairId();
    final pair = Pair.fromJson(pairId, (await _db.doc('pairs/$pairId').get()).data() ?? const {});
    // Sent with the current setting, so it goes the same way as other lines.
    await sendChatEvent(ChatEvent.ttlRequest, ttl: pair.chatTtl, text: ttl.name);
  }

  @override
  Future<void> declineChatTtl(ChatMessage request) async {
    final pairId = await _requirePairId();
    final pair = Pair.fromJson(pairId, (await _db.doc('pairs/$pairId').get()).data() ?? const {});
    await sendChatEvent(
      ChatEvent.ttlDecline,
      about: ReplyRef(id: request.id, senderId: request.senderId, preview: request.preview),
      ttl: pair.chatTtl,
      text: request.text,
    );
  }

  @override
  Future<void> clearViewedMessages() async {
    final uid = currentUid;
    final pairId = _pairId;
    if (uid == null || pairId == null) return;
    final now = DateTime.now();
    final states = await _db.collection('pairs/$pairId/chatState').get();
    ChatState? partner;
    ChatState? mine;
    for (final d in states.docs) {
      if (d.id == uid) {
        mine = ChatState.fromJson(d.data());
      } else {
        partner = ChatState.fromJson(d.data());
      }
    }
    final myRead = mine?.readAt;
    // They're looking at the chat: don't pull messages from under them.
    // What you've both seen goes for you only (hidden); it's deleted when
    // they leave too.
    final partnerHere = partner?.isInChat(now) ?? false;
    final partnerRead = partner?.readAt;
    // Capped: it runs on every enter, leave and resume (the rest goes next
    // time, or with the server's cleanup).
    final q = await _db
        .collection('pairs/$pairId/messages')
        .where('ttl', isEqualTo: ChatTtl.viewed.name)
        .limit(300)
        .get();
    final batch = _db.batch();
    final seen = <String>[];
    var n = 0;
    for (final d in q.docs) {
      if (d.metadata.hasPendingWrites) continue;
      final m = ChatMessage.fromJson(d.id, d.data());
      // Still uploading: its sender fills in the file next.
      if (m.isSaved || m.uploading || m.createdAt.isAfter(now)) continue;
      // A snap with views left, or a voice note not played yet, waits for that.
      if (!m.consumed) continue;
      // Each side's messages go once the other one has read them.
      final readBy = m.senderId == uid ? partnerRead : myRead;
      if (readBy == null || readBy.isBefore(m.createdAt)) continue;
      if (partnerHere) {
        if (seen.length < 500) seen.add(d.id);
        continue;
      }
      batch.delete(d.reference);
      if (++n == 450) break;
    }
    final hidden = mine?.hidden ?? const <String>{};
    if (partnerHere) {
      // Every one still here is in the list again: deleted ones drop out.
      if (seen.toSet().difference(hidden).isEmpty && hidden.length == seen.length) return;
      await _db.doc('pairs/$pairId/chatState/$uid').set({'hidden': seen}, SetOptions(merge: true));
      return;
    }
    if (n > 0) await batch.commit();
    // More than one batch: the rest go next time, still hidden till then.
    if (hidden.isNotEmpty && n < 450) {
      await _db.doc('pairs/$pairId/chatState/$uid').set({'hidden': FieldValue.delete()}, SetOptions(merge: true));
    }
  }

  @override
  Future<void> markInCall({required bool on}) async {
    final uid = currentUid;
    final pairId = _pairId;
    if (uid == null || pairId == null) return;
    await _db.doc('pairs/$pairId/chatState/$uid').set({
      // The server's clock: a phone's own may be minutes off.
      'inCallAt': on ? FieldValue.serverTimestamp() : null,
    }, SetOptions(merge: true));
  }

  @override
  Future<void> setChatOpen({required bool open}) async {
    final uid = currentUid;
    final pairId = _pairId;
    if (uid == null || pairId == null) return;
    await _db.doc('pairs/$pairId/chatState/$uid').set({
      'openUntil': open ? Timestamp.fromDate(DateTime.now().add(const Duration(seconds: 90))) : null,
      // The server's clock too: openUntil is only as right as this phone's.
      'openAt': open ? FieldValue.serverTimestamp() : null,
    }, SetOptions(merge: true));
  }

  /// A readAt we just wrote is a server timestamp that reads as null until
  /// the server answers. Null means "never read", so every partner message
  /// would count as unread for a moment ("9+" flashing on the chat icon).
  /// Use the local time until the real one arrives.
  static Map<String, dynamic> _withPendingReadAt(DocumentSnapshot<Map<String, dynamic>> d) {
    final data = {...?d.data()};
    if (d.metadata.hasPendingWrites && data.containsKey('readAt') && data['readAt'] == null) {
      data['readAt'] = Timestamp.now();
    }
    return data;
  }

  @override
  Stream<Map<String, ChatState>> watchChatState(String pairId) => _db
      .collection('pairs/$pairId/chatState')
      .snapshots()
      .map((q) => {for (final d in q.docs) d.id: ChatState.fromJson(_withPendingReadAt(d))})
      .transform(
        StreamTransformer<Map<String, ChatState>, Map<String, ChatState>>.fromHandlers(
          handleError: (e, st, sink) => _isPermissionDenied(e) ? sink.add(const {}) : sink.addError(e, st),
        ),
      );

  @override
  Future<void> markChatDelivered() async {
    final uid = currentUid;
    final pairId = _pairId;
    if (uid == null || pairId == null) return;
    await _db.doc('pairs/$pairId/chatState/$uid').set({
      'deliveredAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> markChatRead({required DateTime upTo}) async {
    final uid = currentUid;
    final pairId = _pairId;
    if (uid == null || pairId == null) return;
    await _db.doc('pairs/$pairId/chatState/$uid').set({'readAt': Timestamp.fromDate(upTo)}, SetOptions(merge: true));
  }

  @override
  Future<CallJoin> startCall() async => CallJoin.fromJson(await _call('startCall', const {}));

  @override
  Future<CallJoin> answerCall(String callId) async => CallJoin.fromJson(await _call('answerCall', {'callId': callId}));

  @override
  Future<void> endCall(String callId, {bool timeout = false, bool failed = false, bool decline = false}) async {
    await _call('endCall', {
      'callId': callId,
      if (timeout) 'reason': 'timeout',
      if (failed) 'reason': 'failed',
      if (decline) 'reason': 'decline',
    });
  }

  @override
  Future<String?> endUnanswered(String callId) async {
    final r = await _call('endCall', {'callId': callId, 'reason': 'timeout'});
    return r['status'] == null ? r['current'] as String? : null;
  }

  @override
  Future<void> nudgeCall(String callId) async {
    await _call('nudgeCall', {'callId': callId});
  }

  @override
  Stream<Call?> watchCall(String callId) {
    final pairId = _pairId;
    if (pairId == null) return Stream.value(null);
    return _db
        .doc('pairs/$pairId/calls/$callId')
        .snapshots()
        .map((d) => d.exists ? Call.fromJson(d.id, d.data()!) : null)
        .transform(
          StreamTransformer<Call?, Call?>.fromHandlers(
            handleError: (e, st, sink) => _isPermissionDenied(e) ? sink.add(null) : sink.addError(e, st),
          ),
        );
  }

  @override
  Future<void> setTyping({required bool typing}) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/chatState/$_uid').set({
      'typingUntil': typing ? Timestamp.fromDate(DateTime.now().add(const Duration(seconds: 6))) : null,
      'typingAt': typing ? FieldValue.serverTimestamp() : null,
    }, SetOptions(merge: true));
  }

  /// `pairs/{pairId}/audio/{uid}/{id}.m4a` (see storage.rules).
  @override
  Future<String> uploadAudio(String localPath) async {
    final pairId = await _requirePairId();
    final id = _db.collection('pairs/$pairId/messages').doc().id;
    try {
      return await _uploadAudioAs(pairId, id, localPath);
    } on FirebaseException {
      throw const CloserException('Upload failed. Check your connection.');
    }
  }

  /// Uploads to `pairs/{pairId}/audio/{uid}/{id}.m4a`. Throws
  /// [FirebaseException].
  Future<String> _uploadAudioAs(String pairId, String id, String localPath, {UploadControl? control}) async {
    final path = 'pairs/$pairId/audio/$_uid/$id.m4a';
    await _put(path, File(localPath), 'audio/mp4', control);
    return path;
  }

  /// Video snaps: `pairs/{pairId}/media/{uid}/{id}.mp4` (see storage.rules).
  /// Throws [FirebaseException].
  Future<String> _uploadVideoAs(String pairId, String id, String localPath, {UploadControl? control}) async {
    final small = await _shrinkVideo(localPath, control);
    // Couldn't be shrunk and too big for storage: say so instead of a
    // retry that can never work.
    if (await File(small).length() >= maxVideoBytes) {
      if (small != localPath) unawaited(_deleteQuietly(small));
      throw const CloserException('This video is too big to send. Try a shorter one.');
    }
    final path = 'pairs/$pairId/media/$_uid/$id.mp4';
    // Shrinking is the first half of the bar, the upload the second.
    try {
      await _put(path, File(small), 'video/mp4', control, from: 0.5);
    } finally {
      // The compressor keeps its output in the app's files, not the cache.
      if (small != localPath) unawaited(_deleteQuietly(small));
    }
    return path;
  }

  /// storage.rules' limit for a video snap.
  static const maxVideoBytes = 50 * 1024 * 1024;

  /// Phone cameras record 15 s at 20-50 MB; at 960x540 it's a few MB and
  /// still looks sharp on a phone. Falls back to the original on failure.
  Future<String> _shrinkVideo(String localPath, UploadControl? control) async {
    Subscription? sub;
    try {
      // One at a time: the compressor can't run two jobs.
      while (VideoCompress.isCompressing) {
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
      if (control?.cancelled ?? false) throw const SendCancelledException();
      control?.report(0, preparing: true);
      sub = VideoCompress.compressProgress$.subscribe((p) => control?.report(p / 100 * 0.5, preparing: true));
      control?.onCancel = () => unawaited(VideoCompress.cancelCompression());
      final info = await VideoCompress.compressVideo(localPath, quality: VideoQuality.Res960x540Quality);
      final out = info?.path;
      if (control?.cancelled ?? false) {
        if (out != null) unawaited(_deleteQuietly(out));
        throw const SendCancelledException();
      }
      if (out == null) return localPath;
      if (await File(out).length() >= await File(localPath).length()) {
        unawaited(_deleteQuietly(out));
        return localPath;
      }
      return out;
    } on SendCancelledException {
      rethrow;
    } on Object catch (e) {
      debugPrint('video shrink: $e');
      return localPath;
    } finally {
      sub?.unsubscribe();
      control?.onCancel = null;
    }
  }

  // ------------------------------------------------------------- goodnight

  @override
  Stream<List<Goodnight>> watchGoodnights(String pairId) => _db
      .collection('pairs/$pairId/goodnights')
      .orderBy(FieldPath.documentId, descending: true)
      // Eight weeks and a bit: the insights chart spans eight.
      .limit(60)
      .snapshots()
      .map((q) => q.docs.map((d) => Goodnight.fromJson(d.id, d.data())).toList())
      .transform(_emptyOnPermissionDenied());

  @override
  Future<void> sendGoodnight(GoodnightEntry entry, {String? night}) async {
    checkGoodnight(entry);
    final pairId = await _requirePairId();
    final photo = entry.momentPhotoPath == null ? null : await uploadPhoto(entry.momentPhotoPath!);
    final voice = entry.voicePath == null ? null : await uploadAudio(entry.voicePath!);
    final key = night ?? Goodnight.keyFor(DateTime.now());
    await _db.doc('pairs/$pairId/goodnights/$key').set({
      'entries': {
        _uid: {
          'message': _clip(entry.message.trim(), GoodnightEntry.maxText),
          'moment': _clip(entry.moment.trim(), GoodnightEntry.maxText),
          'momentPhotoPath': photo,
          'voicePath': voice,
          'voiceMs': entry.voiceMs,
          'kiss': entry.kiss,
          'sentAt': FieldValue.serverTimestamp(),
        },
      },
    }, SetOptions(merge: true));
  }

  // -------------------------------------------------------------- insights

  @override
  Stream<List<MoodEntry>> watchMoodLog(String pairId) => _db
      .collection('pairs/$pairId/moods')
      .orderBy('date', descending: true)
      .limit(200)
      .snapshots()
      .map((q) => q.docs.map((d) => MoodEntry.fromJson(d.data())).toList())
      .transform(_emptyOnPermissionDenied());

  // ----------------------------------------------------------------- games

  @override
  Stream<List<Game>> watchGames(String pairId) => _db
      .collection('pairs/$pairId/games')
      .orderBy('createdAt', descending: true)
      .limit(50)
      .snapshots()
      .map((q) => q.docs.map((d) => Game.fromJson(d.id, d.data())).toList());

  @override
  Stream<Game?> watchGame(String pairId, String gameId) =>
      _db.doc('pairs/$pairId/games/$gameId').snapshots().map((d) => d.exists ? Game.fromJson(d.id, d.data()!) : null);

  @override
  Future<Game> startGame({GameSource source = GameSource.duosy, List<String> questionIds = const []}) async {
    final data = await _call('startGame', {
      'source': source.name,
      if (questionIds.isNotEmpty) 'questionIds': questionIds,
    });
    return Game.fromJson(data['id'] as String, data);
  }

  @override
  Stream<List<MyQuestion>> watchMyQuestions(String pairId) => _db
      .collection('pairs/$pairId/myQuestions')
      .where('authorUid', isEqualTo: _uid)
      .snapshots()
      .map((q) {
        final list = q.docs.map((d) => MyQuestion.fromJson(d.id, d.data())).toList()
          ..sort((a, b) => (b.createdAt ?? DateTime(0)).compareTo(a.createdAt ?? DateTime(0)));
        return list;
      })
      .transform(_emptyOnPermissionDenied());

  @override
  Future<void> saveMyQuestion(MyQuestion question) async {
    final pairId = await _requirePairId();
    final col = _db.collection('pairs/$pairId/myQuestions');
    final data = {
      'authorUid': _uid,
      'text': question.text.trim(),
      'options': [for (final o in question.options) o.trim()],
      'answer': question.answer,
    };
    if (question.id.isEmpty) {
      await col.add({...data, 'createdAt': FieldValue.serverTimestamp()});
    } else {
      await col.doc(question.id).update(data);
    }
  }

  @override
  Future<void> deleteMyQuestion(String id) async {
    final pairId = await _requirePairId();
    await _db.doc('pairs/$pairId/myQuestions/$id').delete();
  }

  @override
  Future<void> cancelGame(String gameId) async {
    await _call('cancelGame', {'gameId': gameId});
  }

  @override
  Future<void> setGameSchedule(GameSchedule schedule) async {
    await _call('setGameSchedule', schedule.toJson());
  }

  @override
  Future<void> submitGameAnswers(String gameId, List<int> answers) async {
    await _call('submitGameAnswers', {'gameId': gameId, 'answers': answers});
  }

  // ------------------------------------------------------ themes & premium

  @override
  Future<void> setWidgetTheme(String themeId) async {
    final pairId = await _requirePairId();
    try {
      await _db.doc('pairs/$pairId').update({'widgetTheme.$_uid': themeId});
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        throw const LimitReachedException('plus', 'This theme is part of Duosy Plus.');
      }
      rethrow;
    }
  }

  @override
  Future<void> debugSetPremium({required bool active}) {
    throw UnsupportedError('Premium is set by the RevenueCat webhook on the Firebase backend.');
  }

  // ------------------------------------------------------------------- FCM

  @override
  Future<void> registerDevice({bool askPermission = true}) async {
    if (currentUid == null) return;
    // FCM has no emulator: the demo project can't get a push token.
    if (useFirebaseEmulator) return;
    final messaging = FirebaseMessaging.instance;
    if (askPermission) {
      await messaging.requestPermission();
    } else {
      final status = (await messaging.getNotificationSettings()).authorizationStatus;
      if (status != AuthorizationStatus.authorized && status != AuthorizationStatus.provisional) return;
    }
    // Classic registration tokens: the functions send with sendEachForMulticast.
    // ignore: deprecated_member_use
    final token = await messaging.getToken();
    if (token != null) await _registerToken(token);
    // Token refresh for the same classic-token flow as above.
    // ignore: deprecated_member_use
    _tokenSub ??= messaging.onTokenRefresh.listen(
      (t) => unawaited(
        _registerToken(t).catchError((Object e) {
          debugPrint('registerFcmToken failed: $e');
        }),
      ),
    );
  }

  Future<void> _registerToken(String token, {NotificationPreview? preview}) async {
    if (currentUid == null) return;
    _fcmToken = token;
    final prefs = await SharedPreferences.getInstance();
    // Also refreshes the zone (travel, daylight-saving rule changes).
    final result = await _call('registerFcmToken', {
      'token': token,
      'timezone': await deviceTimezone(),
      // The server swaps these in its notifications to this phone.
      'missingEmoji': ?EmojiSupport.missing,
      // And writes them in the app's language.
      'language': backgroundL10n(await SharedPreferences.getInstance()).localeName,
      if (preview != null || prefs.containsKey(NotificationPreviews.key))
        'notificationPreview': (preview ?? NotificationPreviews.read(prefs)).name,
    });
    if (preview != null && result['notificationPreview'] != preview.name) {
      throw StateError('The backend did not confirm the notification preview policy');
    }
    if (preview == null &&
        result['notificationPreview'] is String &&
        result['notificationPreview'] != 'full' &&
        !prefs.containsKey(NotificationPreviews.key)) {
      await NotificationPreviews.save(
        prefs,
        NotificationPreview.parse(result['notificationPreview']),
        backgroundL10n(prefs),
      );
    }
  }

  // --------------------------------------------------------------- helpers

  Future<String> _requirePairId() async {
    final cached = _pairId;
    if (cached != null) return cached;
    final snap = await _db.doc('users/$_uid').get();
    final pairId = snap.data()?['pairId'] as String?;
    if (pairId == null) {
      throw const CloserException("You're not connected to anyone yet.");
    }
    return _pairId = pairId;
  }

  /// Export and account deletion run up to 9 minutes on the server; the
  /// default 60 s would report a failure while the work goes on.
  static const _longCall = Duration(minutes: 9, seconds: 30);

  Future<Map<String, dynamic>> _call(String name, Map<String, Object?> data, {Duration? timeout}) async {
    try {
      final callable = timeout == null
          ? _functions.httpsCallable(name)
          : _functions.httpsCallable(name, options: HttpsCallableOptions(timeout: timeout));
      final result = await callable.call<Object?>(data);
      final value = _deep(result.data);
      return value is Map<String, dynamic> ? value : <String, dynamic>{};
    } on FirebaseFunctionsException catch (e) {
      throw _mapError(e);
    }
  }

  Exception _mapError(FirebaseFunctionsException e) {
    final details = _deep(e.details);
    final map = details is Map<String, dynamic> ? details : const <String, dynamic>{};
    final message = friendlyServerMessage(e.code, e.message);
    final limit = map['limit'] as String?;
    if (e.code == 'resource-exhausted' && limit == 'taps') {
      final wait = (map['retryAfterMs'] as num?)?.toInt() ?? FreeLimits.tapCooldown.inMilliseconds;
      return TapCooldownException(message, Duration(milliseconds: wait.clamp(0, 60000)));
    }
    if (e.code == 'resource-exhausted' && limit != null) {
      return _paywallLimits.contains(limit) ? LimitReachedException(limit, message) : CloserException(message);
    }
    switch (e.code) {
      case 'unavailable':
      case 'deadline-exceeded':
        return const NetworkException();
      case 'unauthenticated':
        return const CloserException('Please sign in again.');
      case 'internal':
      case 'aborted':
      case 'unknown':
        return const ServerHiccupException();
      default:
        return CloserException(message);
    }
  }

  static Object? _deep(Object? v) {
    if (v is Map) {
      return v.map<String, dynamic>((k, x) => MapEntry('$k', _deep(x)));
    }
    if (v is List) return v.map(_deep).toList();
    return v;
  }

  static bool _isPermissionDenied(Object e) => e is FirebaseException && e.code == 'permission-denied';

  /// After unpairing (or before a doc exists) listeners can be denied; turn
  /// that into `null` instead of an error.
  static StreamTransformer<T?, T?> _nullOnPermissionDenied<T>() => StreamTransformer<T?, T?>.fromHandlers(
    handleError: (e, st, sink) {
      if (_isPermissionDenied(e)) {
        sink.add(null);
      } else {
        sink.addError(e, st);
      }
    },
  );

  /// Like [_nullOnPermissionDenied] for list streams.
  static StreamTransformer<List<T>, List<T>> _emptyOnPermissionDenied<T>() =>
      StreamTransformer<List<T>, List<T>>.fromHandlers(
        handleError: (e, st, sink) {
          if (_isPermissionDenied(e)) {
            sink.add(<T>[]);
          } else {
            sink.addError(e, st);
          }
        },
      );

  static String _clip(String s, int max) => s.length <= max ? s : s.substring(0, max);

  static String _contentType(String path) {
    final p = path.toLowerCase();
    if (p.endsWith('.png')) return 'image/png';
    if (p.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }
}
