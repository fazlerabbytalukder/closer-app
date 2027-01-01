import 'dart:async';

import 'package:closer_app/core/data/firebase/firebase_setup.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/call_log.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Whose connection is struggling during a call.
enum WeakLink { you, partner }

/// Where a call's sound plays ([route] is Agora's number for it).
enum AudioOutput {
  phone(1),
  speaker(3),
  headphones(0),
  bluetooth(5);

  AudioOutput(this.route);

  final int route;

  /// How loud the partner plays here, as Agora's playback volume (100 is
  /// as received, up to 400 with clipping protection). A voice call on the
  /// loudspeaker uses the quiet call volume, so it's boosted there; at the
  /// ear or in headphones the normal level is already loud enough.
  int get playbackVolume => this == speaker ? speakerBoost : 100;

  /// Playback volume on the loudspeaker.
  static const speakerBoost = 250;

  /// From Agora's onAudioRoutingChanged.
  static AudioOutput fromRouting(int routing) => switch (routing) {
    0 || 2 => headphones,
    3 || 4 => speaker,
    5 || 10 => bluetooth,
    _ => phone,
  };
}

/// One call's audio. Calls are off for launch (AppConfig.callsEnabled), so the
/// Agora SDK (about 40 MB of native code) is left out of the app and this
/// joins nothing. The Agora version is in git history (commit e12ffc0,
/// lib/core/services/calls.dart): bring it and agora_rtc_engine back to
/// turn calls on.
class CallAudio {
  /// The partner is in the channel (their audio is coming through).
  final partnerHere = ValueNotifier<bool>(false);

  /// Why the partner last left: true when they left the channel themselves.
  bool partnerQuit = false;

  /// Audio from the partner has played at least once.
  bool heardPartner = false;

  /// This phone is connected to the call.
  final online = ValueNotifier<bool>(true);

  /// The partner tapped Mute (their silence isn't a bad line).
  final partnerMuted = ValueNotifier<bool>(false);

  /// Where the sound plays right now.
  final output = ValueNotifier<AudioOutput>(AudioOutput.phone);

  bool bluetoothSeen = false;
  bool headphonesSeen = false;

  /// Whose network is bad right now (sound may break up): null when fine.
  final weak = ValueNotifier<WeakLink?>(null);

  Future<void> join(CallJoin j) async => throw const CallProblem('Calls are not available in this version.');

  Future<void> ringback({required bool on}) async {}

  Future<void> mute({required bool on}) async {}

  Future<void> useOutput(AudioOutput o) async => output.value = o;

  Future<void> leave() async => partnerHere.value = false;
}

/// The phone's own call UI (Android full-screen ringing, the ongoing call
/// notification), via flutter_callkit_incoming.
abstract final class CallRinger {
  static const _purple = '#6A3DF0';

  /// Rings for an incoming call (from the "call" push).
  static Future<void> ring(Map<String, dynamic> data) async {
    final callId = '${data['callId'] ?? ''}';
    if (callId.isEmpty) return;
    // Already on it (a late push, or the "is calling you" notice tapped mid-
    // call): no ringing screen over the live call.
    if (onScreen == callId || await CallOnThisPhone.isOn(callId)) return;
    final name = '${data['callerName'] ?? ''}';
    final photo = '${data['callerPhoto'] ?? ''}';
    final l10n = backgroundL10n(await SharedPreferences.getInstance());
    final who = name.isEmpty ? l10n.ntPerson : name;
    await FlutterCallkitIncoming.showCallkitIncoming(
      CallKitParams(
        id: callId,
        nameCaller: who,
        appName: 'Duosy',
        avatar: photo.isEmpty ? null : photo,
        handle: l10n.content('Duosy audio call'),
        duration: int.tryParse('${data['ringMs'] ?? ''}') ?? 45000,
        // The chat's "Missed call" notification says it already.
        missedCallNotification: const NotificationParams(showNotification: false),
        callingNotification: NotificationParams(
          showNotification: true,
          subtitle: l10n.ntCallWith(who),
          callbackText: l10n.content('Hang up'),
          isShowCallback: true,
        ),
        extra: {'incoming': '1', 'pairId': '${data['pairId'] ?? ''}'},
        android: AndroidParams(
          // Android's own call notification (CallStyle on 14+, the standard
          // one with Accept / Decline before). The plugin's custom layout
          // gets cut off in the pop-up on Android 13 and older.
          isCustomNotification: false,
          isShowCallID: true,
          isShowLogo: false,
          ringtonePath: 'system_ringtone_default',
          backgroundColor: _purple,
          actionColor: '#2ECC71',
          textColor: '#FFFFFF',
          incomingCallNotificationChannelName: l10n.content('Incoming calls'),
          missedCallNotificationChannelName: l10n.content('Missed calls'),
          isShowFullLockedScreen: true,
          textAccept: l10n.content('Accept'),
          textDecline: l10n.content('Decline'),
        ),
        ios: const IOSParams(handleType: 'generic', supportsVideo: false, audioSessionMode: 'voiceChat'),
      ),
    );
    // Tell the caller it really rings (they see "Calling…" until then).
    unawaited(_confirmRinging(callId));
  }

  /// Accept was tapped on the ringing screen: tell the server at once, so
  /// the caller's ring-out doesn't end the call while this app starts up.
  static Future<void> pickingUp(String callId) async {
    try {
      if (FirebaseAuth.instance.currentUser == null) {
        await FirebaseAuth.instance
            .authStateChanges()
            .firstWhere((u) => u != null)
            .timeout(const Duration(seconds: 10));
      }
      await FirebaseFunctions.instanceFor(region: 'europe-west1')
          .httpsCallable('callRinging')
          .call<Object?>({'callId': callId, 'pickingUp': true});
    } on Object catch (e) {
      CallLog.problem('picking up', e);
    }
  }

  static Future<void> _confirmRinging(String callId) async {
    try {
      // In the background isolate sign-in is restored a moment after start.
      if (FirebaseAuth.instance.currentUser == null) {
        await FirebaseAuth.instance
            .authStateChanges()
            .firstWhere((u) => u != null)
            .timeout(const Duration(seconds: 10));
      }
      final res = await FirebaseFunctions.instanceFor(region: 'europe-west1')
          .httpsCallable('callRinging')
          .call<Object?>({'callId': callId});
      // A push that arrived late, for a call that's already over (or was
      // answered on another of your devices): stop ringing now.
      final data = res.data;
      if (data is Map && data['ringing'] == false) await stop(callId);
    } on Object catch (e) {
      CallLog.problem('confirm ringing', e);
    }
  }

  /// Stops ringing for a call answered on another of your phones. The
  /// phone that took it (its call is accepted, or on screen) keeps it.
  static Future<void> stopUnlessTaken(String callId) async {
    if (onScreen == callId) return;
    try {
      final calls = await FlutterCallkitIncoming.activeCalls();
      final here = calls.where((c) => c.id == callId).firstOrNull;
      if (here == null || here.isAccepted) return;
    } on Object catch (e) {
      debugPrint('callkit activeCalls: $e');
      return;
    }
    // Not taken here: a Decline, which the server ignores for a call
    // that's already answered.
    await stop(callId);
  }

  /// The call whose screen is open on this phone (set by the call screen).
  static String? onScreen;

  /// The ongoing-call notification for a call you started (it keeps the
  /// microphone working while the app is in the background).
  static Future<void> outgoing(String callId, String name) async {
    final l10n = backgroundL10n(await SharedPreferences.getInstance());
    await FlutterCallkitIncoming.startCall(
      CallKitParams(
        id: callId,
        nameCaller: name,
        appName: 'Duosy',
        handle: l10n.content('Duosy audio call'),
        callingNotification: NotificationParams(
          showNotification: true,
          subtitle: l10n.ntCallWith(name),
          callbackText: l10n.content('Hang up'),
          isShowCallback: true,
        ),
        // Android's own layout here too (the custom one gets cut off).
        android: const AndroidParams(isCustomNotification: false, isShowLogo: false, backgroundColor: _purple),
        ios: const IOSParams(handleType: 'generic', supportsVideo: false, audioSessionMode: 'voiceChat'),
      ),
    );
  }

  static Future<void> connected(String callId) async {
    try {
      await FlutterCallkitIncoming.setCallConnected(callId);
    } on Object catch (e) {
      debugPrint('callkit connected: $e');
    }
  }

  /// Stops the ringing or the ongoing-call notification.
  static Future<void> stop(String callId) async {
    try {
      await FlutterCallkitIncoming.endCall(callId);
    } on Object catch (e) {
      debugPrint('callkit end: $e');
    }
  }

  /// An incoming call accepted from the ringing screen while the app was
  /// closed: the app opens on it once it has started.
  static Future<String?> acceptedOnLaunch() async {
    try {
      final calls = await FlutterCallkitIncoming.activeCalls();
      for (final c in calls) {
        if (c.isAccepted && c.extra?['incoming'] == '1') return c.id;
      }
    } on Object catch (e) {
      debugPrint('callkit activeCalls: $e');
    }
    return null;
  }
}

/// The call this phone is on, saved where the background handler can read
/// it: "Hang up" on the call's notification after the app was swiped away
/// ends it then, and a call answered on another device is never ended from
/// here.
abstract final class CallOnThisPhone {
  static const _key = 'call_on_this_phone_v1';

  static Future<void> set(String? callId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      callId == null ? await prefs.remove(_key) : await prefs.setString(_key, callId);
    } on Object catch (e) {
      debugPrint('call on this phone: $e');
    }
  }

  static Future<bool> isOn(String callId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      return prefs.getString(_key) == callId;
    } on Object catch (_) {
      return false;
    }
  }
}

/// Declines or times out an incoming call while the app is closed (the
/// ringing screen runs without it), and hangs up a call whose app was swiped
/// away mid-call. Registered from main() (and started by the plugin itself
/// when a push started the app).
@pragma('vm:entry-point')
Future<void> callkitBackgroundHandler(CallEvent event) async {
  if (event case CallEventActionCallAccept(:final callKitParams)) {
    await initCloserFirebase();
    await CallRinger.pickingUp(callKitParams.id);
    return;
  }
  // "Hang up" on the call's notification with no app to hear it.
  final hangUp = switch (event) {
    CallEventActionCallEnded(:final callKitParams) => callKitParams.id,
    CallEventActionCallCallback(:final id) => id,
    _ => '',
  };
  if (hangUp.isNotEmpty && !await CallOnThisPhone.isOn(hangUp)) return;
  final (String id, String? reason) = switch (event) {
    CallEventActionCallDecline(:final callKitParams) => (callKitParams.id, 'decline'),
    CallEventActionCallTimeout(:final id) => (id, 'timeout'),
    _ when hangUp.isNotEmpty => (hangUp, null),
    _ => ('', null),
  };
  if (id.isEmpty) return;
  if (hangUp.isNotEmpty) {
    await CallOnThisPhone.set(null);
    await FlutterCallkitIncoming.endCall(hangUp).catchError((Object _) {});
  }
  try {
    await initCloserFirebase();
    // Sign-in is restored a moment after start: without it the server
    // refuses, and the caller would ring on until the timeout.
    if (FirebaseAuth.instance.currentUser == null) {
      await FirebaseAuth.instance.authStateChanges().firstWhere((u) => u != null).timeout(const Duration(seconds: 10));
    }
    await FirebaseFunctions.instanceFor(region: 'europe-west1')
        .httpsCallable('endCall')
        .call<Object?>({'callId': id, 'reason': ?reason});
  } on Object catch (e) {
    CallLog.problem('background endCall', e);
  }
}

/// Turns the screen off while the phone is held to the ear during a call
/// (Android's proximity sensor; does nothing where there's none).
abstract final class CallProximity {
  static const _channel = MethodChannel('app.closer/proximity');
  static bool _on = false;

  static Future<void> set({required bool on}) async {
    if (on == _on || defaultTargetPlatform != TargetPlatform.android) return;
    _on = on;
    try {
      await _channel.invokeMethod<void>('set', on);
    } on Object catch (e) {
      debugPrint('proximity: $e');
    }
  }
}
