import 'package:closer_app/core/data/backend_factory.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/services/calls.dart';
import 'package:closer_app/core/services/emoji_support.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:flutter/services.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StartupData {
  const StartupData({required this.preferences, required this.backend});

  final SharedPreferences preferences;
  final CloserBackend backend;
}

/// Startup can fail or outlive the UI's deadline. Share pending work and
/// resume from the failed step, without recreating services already started.
class StartupInitializer {
  StartupInitializer({
    this.bubble = false,
    Future<SharedPreferences> Function()? loadPreferences,
    Future<void> Function()? setOrientation,
    Future<void> Function(SharedPreferences)? loadEmoji,
    Future<CloserBackend> Function()? loadBackend,
    Future<void> Function()? initializeNotifications,
    Future<void> Function()? registerCallHandler,
  }) : _loadPreferences = loadPreferences ?? SharedPreferences.getInstance,
       _setOrientation = setOrientation ?? _portrait,
       _loadEmoji = loadEmoji ?? _emoji,
       _loadBackend = loadBackend ?? createBackend,
       _initializeNotifications = initializeNotifications ?? _notifications,
       _registerCallHandler = registerCallHandler ?? _calls;

  final bool bubble;
  final Future<SharedPreferences> Function() _loadPreferences;
  final Future<void> Function() _setOrientation;
  final Future<void> Function(SharedPreferences) _loadEmoji;
  final Future<CloserBackend> Function() _loadBackend;
  final Future<void> Function() _initializeNotifications;
  final Future<void> Function() _registerCallHandler;
  SharedPreferences? _preferences;
  CloserBackend? _backend;
  Future<StartupData>? _pending;
  bool _orientationReady = false;
  bool _emojiReady = false;
  bool _notificationsReady = false;
  bool _callHandlerReady = false;

  /// Available even when a later startup step fails, for localized recovery UI.
  SharedPreferences? get preferences => _preferences;

  Future<StartupData> load() => _pending ??= _load();

  Future<StartupData> _load() async {
    try {
      return await _initialize();
    } on Object {
      _pending = null;
      rethrow;
    }
  }

  Future<StartupData> _initialize() async {
    final prefs = _preferences ??= await _loadPreferences();
    if (!bubble && !_orientationReady) {
      await _setOrientation();
      _orientationReady = true;
    }
    if (!_emojiReady) {
      await _loadEmoji(prefs);
      _emojiReady = true;
    }
    final backend = _backend ??= await _loadBackend();
    if (!bubble && !_notificationsReady) {
      await _initializeNotifications();
      _notificationsReady = true;
    }
    if (!bubble && !backend.isSimulated && !_callHandlerReady) {
      await _registerCallHandler();
      _callHandlerReady = true;
    }
    return StartupData(preferences: prefs, backend: backend);
  }

  static Future<void> _portrait() => SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  static Future<void> _emoji(SharedPreferences prefs) => EmojiSupport.load(prefs: prefs);

  static Future<void> _notifications() => NotificationService.instance.init();

  static Future<void> _calls() async {
    // The ringing integration is optional; its failure mustn't prevent entry.
    try {
      await FlutterCallkitIncoming.onBackgroundMessage(callkitBackgroundHandler).timeout(const Duration(seconds: 2));
    } on Object {
      // Native call support may be unavailable on this platform.
    }
  }
}
