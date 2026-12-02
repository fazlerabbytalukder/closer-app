import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Chat privacy, backed by `packages/closer_screen_guard` on Android (the
/// app and the chat head) and `AppDelegate.swift` on iOS:
///
/// * [screenshots] fires when the user takes a screenshot of the app
///   (Android 14+ and iOS directly; older Android when a new picture is
///   saved to the gallery while the app is on screen).
/// * [recording] fires when screen recording starts (true) or stops
///   (Android 15+ and iOS); older Android only learns of it once the
///   recording is saved, and then reports a start and a stop together.
///   [isRecording] is the state right now.
/// * [secure] blocks screenshots and screen recording (Android only — iOS
///   doesn't allow it, so there we rely on the screenshot notice).
abstract final class ScreenGuard {
  static const _channel = MethodChannel('app.closer/screen_guard');
  static final _shots = StreamController<void>.broadcast();
  static final _recording = StreamController<bool>.broadcast();
  static var _listening = false;
  static var _recordingReported = false;
  static var _secureCount = 0;

  static void _listen() {
    if (_listening) return;
    _listening = true;
    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'screenshot':
          _shots.add(null);
        case 'recording':
          final on = call.arguments == true;
          if (!on) _recordingReported = false;
          _recording.add(on);
      }
    });
  }

  static Stream<void> get screenshots {
    _listen();
    return _shots.stream;
  }

  static Stream<bool> get recording {
    _listen();
    return _recording.stream;
  }

  /// True for the first caller during a recording, false after that until
  /// the recording stops: one chat line per recording, even if the chat is
  /// closed and opened again while it runs. On Android the claim is held
  /// natively, so the app and an open chat head don't both post a line.
  static Future<bool> claimRecordingReport() async {
    try {
      final claimed = await _channel.invokeMethod<bool>('claimRecordingReport');
      if (claimed != null) return claimed;
    } on MissingPluginException {
      // iOS (one window) and tests: claimed here instead.
    } on PlatformException catch (e) {
      debugPrint('ScreenGuard.claimRecordingReport: $e');
    }
    if (_recordingReported) return false;
    _recordingReported = true;
    return true;
  }

  static Future<bool> isRecording() async {
    try {
      return await _channel.invokeMethod<bool>('isRecording') ?? false;
    } on Object catch (e) {
      debugPrint('ScreenGuard.isRecording: $e');
      return false;
    }
  }

  /// The app is about to save a photo to the gallery itself. On older
  /// Android, screenshots are spotted as new gallery pictures; this keeps
  /// that save from counting as one.
  static Future<void> ignoreOwnMedia() async {
    try {
      await _channel.invokeMethod<void>('ignoreOwnMedia');
    } on Object catch (e) {
      debugPrint('ScreenGuard.ignoreOwnMedia: $e');
    }
  }

  /// Blocks screenshots until the matching [release]. Nested calls are
  /// counted so two protected screens don't unlock each other.
  static Future<void> secure() async {
    _secureCount++;
    if (_secureCount == 1) await _set(on: true);
  }

  static Future<void> release() async {
    if (_secureCount == 0) return;
    _secureCount--;
    if (_secureCount == 0) await _set(on: false);
  }

  static Future<void> _set({required bool on}) async {
    try {
      await _channel.invokeMethod<bool>('setSecure', on);
    } on Object catch (e) {
      // Tests and platforms without the channel.
      debugPrint('ScreenGuard.setSecure: $e');
    }
  }
}
