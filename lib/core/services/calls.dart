import 'dart:async';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:closer_app/core/data/firebase/firebase_setup.dart';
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

/// One call's audio: an Agora channel named after the call id.
class CallAudio {
  RtcEngine? _engine;

  /// The partner is in the channel (their audio is coming through).
  final partnerHere = ValueNotifier<bool>(false);

  /// Why the partner last left: true when they left the channel themselves,
  /// false when their connection dropped (crash, no network). Set before
  /// [partnerHere] turns false.
  bool partnerQuit = false;

  /// Audio from the partner has played at least once. Agora can list a
  /// partner whose phone just died for a few seconds; without this, such a
  /// call would count as one where people talked.
  bool heardPartner = false;

  /// This phone is connected to the call (false while it has lost the
  /// network and Agora is trying to get back).
  final online = ValueNotifier<bool>(true);

  /// Agora error codes already reported for this call.
  final _reportedErrors = <ErrorCodeType>{};

  /// The partner tapped Mute (their silence isn't a bad line).
  final partnerMuted = ValueNotifier<bool>(false);

  /// Where the sound plays right now.
  final output = ValueNotifier<AudioOutput>(AudioOutput.phone);

  /// A Bluetooth headset / wired headphones were in use during this call:
  /// the Speaker button then offers a choice instead of on/off.
  bool bluetoothSeen = false;
  bool headphonesSeen = false;

  /// Whose network is bad right now (sound may break up): null when fine.
  final weak = ValueNotifier<WeakLink?>(null);

  /// Agora reports every ~2 s; a blip isn't worth a warning, two in a row are.
  final _badStreak = <bool, int>{true: 0, false: 0};

  @visibleForTesting
  void onQuality(int uid, QualityType tx, QualityType rx) {
    bool bad(QualityType q) => q.index >= QualityType.qualityBad.index && q.index <= QualityType.qualityDown.index;
    final mine = uid == 0;
    // Only uplinks: Agora reports both sides' (uid 0 is this phone). The
    // downlink also reads "bad" whenever no sound comes down (the partner
    // is quiet or muted), which would cry wolf.
    _badStreak[mine] = bad(tx) ? _badStreak[mine]! + 1 : 0;
    final next = _badStreak[true]! >= 2
        ? WeakLink.you
        : _badStreak[false]! >= 2
        ? WeakLink.partner
        : null;
    if (weak.value != next) weak.value = next;
  }

  /// [leave] was called: a [join] still on its way stops (the call ended
  /// while the channel was being set up), so the mic never stays on.
  bool _left = false;

  Future<void> join(CallJoin j) async {
    if (_left) return;
    final engine = createAgoraRtcEngine();
    _engine = engine;
    bool gone() => _engine != engine;
    await engine.initialize(
      RtcEngineContext(
        appId: j.appId,
        channelProfile: ChannelProfileType.channelProfileCommunication,
        // Agora keeps 5 log files of 2 MB each on the phone by default; we
        // never read them, so keep them small and only warnings.
        logConfig: const LogConfig(fileSizeInKB: 256, level: LogLevel.logLevelWarn),
      ),
    );
    if (gone()) return;
    engine.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (_, _) {
          _joined = true;
          unawaited(_syncRingback());
          // Mute / speaker pressed before the channel was ready.
          unawaited(_apply());
        },
        onUserJoined: (_, _, _) {
          CallLog.step('partner joined the audio');
          partnerHere.value = true;
        },
        onNetworkQuality: (_, uid, tx, rx) => onQuality(uid, tx, rx),
        onRemoteAudioStateChanged: (_, _, state, reason, _) {
          if (state == RemoteAudioState.remoteAudioStateDecoding) heardPartner = true;
          if (reason == RemoteAudioStateReason.remoteAudioReasonRemoteMuted) partnerMuted.value = true;
          if (reason == RemoteAudioStateReason.remoteAudioReasonRemoteUnmuted) partnerMuted.value = false;
        },
        onAudioRoutingChanged: (routing) {
          final o = AudioOutput.fromRouting(routing);
          if (o == AudioOutput.bluetooth) bluetoothSeen = true;
          if (o == AudioOutput.headphones) headphonesSeen = true;
          // The headset chosen was unplugged / switched off: forget the
          // choice, so Mute (which re-applies it) doesn't aim at it again.
          final wanted = _wantedOutput;
          if ((wanted == AudioOutput.bluetooth || wanted == AudioOutput.headphones) && o != wanted) {
            _wantedOutput = null;
          }
          output.value = o;
          // Louder on the loudspeaker, normal at the ear / in headphones,
          // whoever moved the sound (the user, or a headset being plugged).
          unawaited(_syncPlaybackVolume(o));
        },
        onUserOffline: (_, _, reason) {
          CallLog.step('partner left the audio (${reason.name})');
          partnerMuted.value = false;
          // Their old reports say nothing about their next connection.
          _badStreak[false] = 0;
          if (weak.value == WeakLink.partner) weak.value = null;
          partnerQuit = reason == UserOfflineReasonType.userOfflineQuit;
          partnerHere.value = false;
        },
        onConnectionStateChanged: (_, state, reason) {
          CallLog.step('connection ${state.name} (${reason.name})');
          if (state == ConnectionStateType.connectionStateConnected) {
            online.value = true;
          } else if (state == ConnectionStateType.connectionStateReconnecting ||
              state == ConnectionStateType.connectionStateFailed) {
            online.value = false;
          }
        },
        // The token lasts up to 4 hours, or the call time left today: get a
        // fresh one just before it runs out (refused once the day's time is
        // used up: then Agora drops the call).
        onTokenPrivilegeWillExpire: (_, _) => unawaited(_renewToken(j.callId, engine)),
        onError: (err, msg) {
          // Agora can repeat an error every few seconds: one report each.
          if (_reportedErrors.add(err)) CallLog.problem('agora', CallProblem('${err.name} $msg'));
        },
      ),
    );
    await engine.enableAudio();
    if (gone()) return;
    // Voice, not music: a speech profile, and AI noise suppression (fans,
    // traffic, keyboard) from Agora's extension that ships with the app.
    try {
      await engine.setAudioProfile(profile: AudioProfileType.audioProfileSpeechStandard);
      await engine.setAINSMode(enabled: true, mode: AudioAinsMode.ainsModeBalanced);
    } on Object catch (e) {
      CallLog.problem('audio quality setup', e);
    }
    if (gone()) return;
    await engine.setDefaultAudioRouteToSpeakerphone(false);
    if (gone()) return;
    await engine.joinChannel(
      token: j.token,
      channelId: j.callId,
      uid: j.uid,
      options: const ChannelMediaOptions(
        clientRoleType: ClientRoleType.clientRoleBroadcaster,
        channelProfile: ChannelProfileType.channelProfileCommunication,
        publishMicrophoneTrack: true,
        autoSubscribeAudio: true,
      ),
    );
  }

  /// Plays the ringback (a short marimba tune) for the caller while the
  /// partner's phone rings. Only this phone hears it (loopback).
  Future<void> ringback({required bool on}) async {
    _wantRingback = on;
    await _syncRingback();
  }

  bool _joined = false;
  bool _wantRingback = false;
  bool _ringbackOn = false;

  Future<void> _syncRingback() async {
    final engine = _engine;
    if (engine == null || !_joined || _wantRingback == _ringbackOn) return;
    _ringbackOn = _wantRingback;
    try {
      if (_ringbackOn) {
        final path = await engine.getAssetAbsolutePath('assets/sounds/ringback.wav');
        if (path == null || !_ringbackOn) return;
        await engine.startAudioMixing(filePath: path, loopback: true, cycle: -1);
      } else {
        await engine.stopAudioMixing();
      }
    } on Object catch (e) {
      debugPrint('ringback: $e');
    }
  }

  bool _muteOn = false;

  /// Chosen by the user (null: Agora's default, Bluetooth if connected).
  AudioOutput? _wantedOutput;

  Future<void> mute({required bool on}) async {
    _muteOn = on;
    if (_joined) await _apply();
  }

  /// Plays the call through [o] (phone earpiece, speaker, headphones,
  /// Bluetooth).
  Future<void> useOutput(AudioOutput o) async {
    _wantedOutput = o;
    output.value = o; // shown at once; Agora confirms with routing changes
    if (_joined) await _apply();
  }

  Future<void> _apply() async {
    final engine = _engine;
    if (engine == null) return;
    try {
      await engine.muteLocalAudioStream(_muteOn);
      // Not setEnableSpeakerphone: it can't move sound off a Bluetooth
      // headset, and Agora says not to mix the two.
      final o = _wantedOutput;
      if (o != null) await engine.setRouteInCommunicationMode(o.route);
    } on Object catch (e) {
      CallLog.problem('mute/output', e);
    }
    // Right away for the chosen output; the routing callback confirms it.
    await _syncPlaybackVolume(_wantedOutput ?? output.value);
  }

  int? _playbackVolume;

  /// Sets the partner's playback volume for where the sound plays now.
  Future<void> _syncPlaybackVolume(AudioOutput o) async {
    final engine = _engine;
    final volume = o.playbackVolume;
    if (engine == null || volume == _playbackVolume) return;
    _playbackVolume = volume;
    try {
      await engine.adjustPlaybackSignalVolume(volume);
    } on Object catch (e) {
      _playbackVolume = null;
      CallLog.problem('playback volume', e);
    }
  }

  Future<void> _renewToken(String callId, RtcEngine engine) async {
    try {
      final res = await FirebaseFunctions.instanceFor(
        region: 'europe-west1',
      ).httpsCallable('renewCallToken').call<Object?>({'callId': callId});
      final data = res.data;
      final token = data is Map ? data['token'] : null;
      if (token is! String || token.isEmpty || _engine != engine) return;
      await engine.renewToken(token);
      CallLog.step('call $callId: token renewed');
    } on Object catch (e) {
      CallLog.problem('renew token', e);
    }
  }

  Future<void> leave() async {
    _left = true;
    final engine = _engine;
    _engine = null;
    _joined = false;
    _wantRingback = false;
    _ringbackOn = false;
    partnerHere.value = false;
    if (engine == null) return;
    try {
      await engine.leaveChannel();
    } on Object catch (e) {
      debugPrint('Agora leave: $e');
    }
    try {
      await engine.release();
    } on Object catch (e) {
      debugPrint('Agora release: $e');
    }
  }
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
    await FlutterCallkitIncoming.showCallkitIncoming(
      CallKitParams(
        id: callId,
        nameCaller: name.isEmpty ? 'Your person' : name,
        appName: 'Duosy',
        avatar: photo.isEmpty ? null : photo,
        handle: 'Duosy audio call',
        duration: int.tryParse('${data['ringMs'] ?? ''}') ?? 45000,
        // The chat's "Missed call" notification says it already.
        missedCallNotification: const NotificationParams(showNotification: false),
        callingNotification: NotificationParams(
          showNotification: true,
          subtitle: 'Call with ${name.isEmpty ? 'your person' : name}',
          callbackText: 'Hang up',
          isShowCallback: true,
        ),
        extra: {'incoming': '1', 'pairId': '${data['pairId'] ?? ''}'},
        android: const AndroidParams(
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
          incomingCallNotificationChannelName: 'Incoming calls',
          missedCallNotificationChannelName: 'Missed calls',
          isShowFullLockedScreen: true,
          textAccept: 'Accept',
          textDecline: 'Decline',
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
      await FirebaseFunctions.instanceFor(
        region: 'europe-west1',
      ).httpsCallable('callRinging').call<Object?>({'callId': callId, 'pickingUp': true});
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
      final res = await FirebaseFunctions.instanceFor(
        region: 'europe-west1',
      ).httpsCallable('callRinging').call<Object?>({'callId': callId});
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
  static Future<void> outgoing(String callId, String name) => FlutterCallkitIncoming.startCall(
    CallKitParams(
      id: callId,
      nameCaller: name,
      appName: 'Duosy',
      handle: 'Duosy audio call',
      callingNotification: NotificationParams(
        showNotification: true,
        subtitle: 'Call with $name',
        callbackText: 'Hang up',
        isShowCallback: true,
      ),
      // Android's own layout here too (the custom one gets cut off).
      android: const AndroidParams(isCustomNotification: false, isShowLogo: false, backgroundColor: _purple),
      ios: const IOSParams(handleType: 'generic', supportsVideo: false, audioSessionMode: 'voiceChat'),
    ),
  );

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
      await FirebaseAuth.instance
          .authStateChanges()
          .firstWhere((u) => u != null)
          .timeout(const Duration(seconds: 10));
    }
    await FirebaseFunctions.instanceFor(
      region: 'europe-west1',
    ).httpsCallable('endCall').call<Object?>({'callId': id, 'reason': ?reason});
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
