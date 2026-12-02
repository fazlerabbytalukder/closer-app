import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Why an incoming call might only sit in the notification shade instead of
/// popping up over the screen (Android, via MainActivity's
/// "app.closer/call_alerts" channel).
@immutable
class CallAlertStatus {
  const CallAlertStatus({
    required this.fullScreen,
    required this.notifications,
    required this.channelImportance,
    required this.manufacturer,
  });

  factory CallAlertStatus.fromMap(Map<Object?, Object?> m) => CallAlertStatus(
    fullScreen: m['fullScreen'] != false,
    notifications: m['notifications'] != false,
    channelImportance: (m['channelImportance'] as num?)?.toInt(),
    manufacturer: '${m['manufacturer'] ?? ''}',
  );

  /// Android 14+: allowed to show a call full screen (over the lock screen).
  final bool fullScreen;
  final bool notifications;

  /// The "Incoming calls" channel's importance (4 = pops up); null before
  /// the first call made the channel.
  final int? channelImportance;
  final String manufacturer;

  /// Android's "high" importance: the level that shows a pop-up.
  static const _high = 4;

  /// The channel was turned down below pop-up level.
  bool get channelTooQuiet => channelImportance != null && channelImportance! < _high;

  /// Phones whose own "floating / banner notifications" switch starts off
  /// for new apps; the app can't read it, only send people there.
  bool get bannerSwitchLikelyOff => const {
    'oppo',
    'realme',
    'oneplus',
    'xiaomi',
    'redmi',
    'poco',
    'vivo',
    'iqoo',
    'huawei',
    'honor',
  }.contains(manufacturer);

  /// Something we know blocks the pop-up.
  bool get blocked => !notifications || !fullScreen || channelTooQuiet;
}

abstract final class CallAlerts {
  static const _channel = MethodChannel('app.closer/call_alerts');
  static const _askedKey = 'call_alerts_asked';

  static Future<CallAlertStatus?> status() async {
    if (kIsWeb || !Platform.isAndroid) return null;
    try {
      final m = await _channel.invokeMethod<Map<Object?, Object?>>('status');
      return m == null ? null : CallAlertStatus.fromMap(m);
    } on Object catch (e) {
      debugPrint('CallAlerts.status: $e');
      return null;
    }
  }

  /// Opens the screen that fixes [s]: the full-screen permission first,
  /// else the "Incoming calls" settings (pop-up / floating switch).
  static Future<bool> openFix(CallAlertStatus s) async {
    try {
      if (!s.fullScreen && await _channel.invokeMethod<bool>('openFullScreenSettings') == true) return true;
      return await _channel.invokeMethod<bool>('openCallChannelSettings') ?? false;
    } on Object catch (e) {
      debugPrint('CallAlerts.openFix: $e');
      return false;
    }
  }

  /// Whether to bring it up unasked (once per install): only when something
  /// blocks the pop-up, or on phones that turn banners off by default.
  static Future<CallAlertStatus?> needsPrompt(SharedPreferences prefs) async {
    if (prefs.getBool(_askedKey) ?? false) return null;
    final s = await status();
    if (s == null || !(s.blocked || s.bannerSwitchLikelyOff)) return null;
    return s;
  }

  static Future<void> markAsked(SharedPreferences prefs) => prefs.setBool(_askedKey, true);
}
