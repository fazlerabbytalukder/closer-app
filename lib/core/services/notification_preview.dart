import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/push_types.dart';
import 'package:closer_bubbles/closer_bubbles.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum NotificationPreview {
  full,
  name,
  generic;

  /// Missing is the previous app behavior; malformed settings fail closed.
  static NotificationPreview parse(Object? value) =>
      value == null ? full : NotificationPreview.values.where((mode) => mode.name == value).firstOrNull ?? generic;
}

/// Shared with native calendar notifications (FlutterSharedPreferences,
/// `flutter.` prefix). Keep the Java NotificationPrivacy constants in sync.
abstract final class NotificationPreviews {
  static const key = 'notification_preview_v1';
  static const textKey = 'notification_preview_text_v1';
  static const channel = MethodChannel('app.closer/notification_preview');

  static NotificationPreview read(SharedPreferences prefs) => NotificationPreview.parse(prefs.get(key));

  static Future<NotificationPreview> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      return read(prefs);
    } on Object {
      return NotificationPreview.generic;
    }
  }

  static NotificationPreview stricter(NotificationPreview local, NotificationPreview? remote) =>
      remote != null && remote.index > local.index ? remote : local;

  static Future<void> save(SharedPreferences prefs, NotificationPreview mode, AppLocalizations l10n) async {
    if (!await prefs.setString(textKey, l10n.ntPrivatePreview) || !await prefs.setString(key, mode.name)) {
      throw StateError('Notification preview preference was not saved');
    }
    await prefs.remove(plainChatLinesKey);
    await prefs.remove('plain_chat_notice_id');
    // Clear posted previews only: native scheduled alarms remain scheduled.
    try {
      await channel.invokeMethod<void>('clear');
    } on Object {
      /* Unsupported desktop/test host. */
    }
    try {
      await ChatBubbles.dismiss();
    } on Object {
      /* No bubbles on this platform. */
    }
  }

  static ({String title, String body}) text({
    required NotificationPreview mode,
    required String title,
    required String body,
    required AppLocalizations l10n,
    String? senderName,
  }) => mode == NotificationPreview.full
      ? (title: title, body: body)
      : (
          title: mode == NotificationPreview.name && senderName?.trim().isNotEmpty == true ? senderName! : 'Duosy',
          body: l10n.ntPrivatePreview,
        );
}
