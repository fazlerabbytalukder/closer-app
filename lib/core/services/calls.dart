import 'dart:async';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:closer_app/core/data/firebase/firebase_setup.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';

/// One call's audio: an Agora channel named after the call id.
class CallAudio {
  RtcEngine? _engine;

  /// The partner is in the channel (their audio is coming through).
  final partnerHere = ValueNotifier<bool>(false);

  /// Why the partner last left: true when they left the channel themselves,
  /// false when their connection dropped (crash, no network). Set before
  /// [partnerHere] turns false.
  bool partnerQuit = false;

  /// This phone is connected to the call (false while it has lost the
  /// network and Agora is trying to get back).
  final online = ValueNotifier<bool>(true);

  Future<void> join(CallJoin j) async {
    final engine = createAgoraRtcEngine();
    _engine = engine;
    await engine.initialize(
      RtcEngineContext(appId: j.appId, channelProfile: ChannelProfileType.channelProfileCommunication),
    );
    engine.registerEventHandler(
      RtcEngineEventHandler(
        onUserJoined: (_, _, _) => partnerHere.value = true,
        onUserOffline: (_, _, reason) {
          partnerQuit = reason == UserOfflineReasonType.userOfflineQuit;
          partnerHere.value = false;
        },
        onConnectionStateChanged: (_, state, _) {
          if (state == ConnectionStateType.connectionStateConnected) {
            online.value = true;
          } else if (state == ConnectionStateType.connectionStateReconnecting ||
              state == ConnectionStateType.connectionStateFailed) {
            online.value = false;
          }
        },
        onError: (err, msg) => debugPrint('Agora error $err: $msg'),
      ),
    );
    await engine.enableAudio();
    await engine.setDefaultAudioRouteToSpeakerphone(false);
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

  Future<void> mute({required bool on}) async => await _engine?.muteLocalAudioStream(on);

  Future<void> speaker({required bool on}) async => await _engine?.setEnableSpeakerphone(on);

  Future<void> leave() async {
    final engine = _engine;
    _engine = null;
    partnerHere.value = false;
    if (engine == null) return;
    try {
      await engine.leaveChannel();
    } on Object catch (e) {
      debugPrint('Agora leave: $e');
    }
    await engine.release();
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
          isCustomNotification: true,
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
  }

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
      android: const AndroidParams(isCustomNotification: true, isShowLogo: false, backgroundColor: _purple),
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

/// Declines or times out an incoming call while the app is closed (the
/// ringing screen runs without it). Registered from main().
@pragma('vm:entry-point')
Future<void> callkitBackgroundHandler(CallEvent event) async {
  final (String id, String? reason) = switch (event) {
    CallEventActionCallDecline(:final callKitParams) => (callKitParams.id, null),
    CallEventActionCallTimeout(:final id) => (id, 'timeout'),
    _ => ('', null),
  };
  if (id.isEmpty) return;
  try {
    await initCloserFirebase();
    await FirebaseFunctions.instanceFor(
      region: 'europe-west1',
    ).httpsCallable('endCall').call<Object?>({'callId': id, 'reason': ?reason});
  } on Object catch (e) {
    debugPrint('callkit background endCall: $e');
  }
}
