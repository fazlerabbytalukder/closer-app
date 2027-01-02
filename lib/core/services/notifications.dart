import 'dart:async';
import 'dart:io';
import 'dart:ui' show Color;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/notification_preview.dart';
import 'package:closer_app/core/services/push_types.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Android notification channels (plan section 13). The server sends to the
/// same channel ids.
abstract final class Channels {
  static const partnerItems = AndroidNotificationChannel(
    'partner_items',
    'Photos, notes & doodles',
    description: 'When your person sends something to your widget',
  );
  static final taps = AndroidNotificationChannel(
    'taps',
    'Thinking of you',
    description: 'Soft buzz when your person taps the heart',
    playSound: false,
    vibrationPattern: Int64List.fromList([0, 80, 120, 80]),
  );
  static const dailyQuestion = AndroidNotificationChannel(
    'daily_question',
    'Daily question',
    description: 'New question and answer reveals',
  );
  static const streak = AndroidNotificationChannel(
    'streak',
    'Streak & plant',
    description: 'Reminders to water your plant',
  );
  static const countdowns = AndroidNotificationChannel(
    'countdowns',
    'Countdowns',
    description: 'Reminders before important dates',
  );
  static const gameTurns = AndroidNotificationChannel(
    'game_turns',
    'Game turns',
    description: "When it's your turn in a game",
  );
  static const account = AndroidNotificationChannel(
    'account',
    'Account',
    description: 'Pairing, unpairing and subscription',
  );

  static const chat = AndroidNotificationChannel(
    'chat',
    'Chat & goodnights',
    description: 'Messages from your person and the goodnight ritual',
    importance: Importance.high,
  );

  static List<AndroidNotificationChannel> get all => [
    partnerItems,
    taps,
    chat,
    dailyQuestion,
    streak,
    countdowns,
    gameTurns,
    account,
  ];
}

/// Thin wrapper around flutter_local_notifications. Notification taps carry a
/// route (payload) that is forwarded to go_router via [taps].
class NotificationService {
  NotificationService._();

  static final instance = NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  final _taps = StreamController<String>.broadcast();
  bool _ready = false;
  String? _launchRoute;
  AppLocalizations _l10n = englishL10n;

  /// Routes from tapped notifications while the app is running.
  Stream<String> get taps => _taps.stream;

  /// Route of the notification that cold-started the app, read once.
  String? takeLaunchRoute() {
    final r = _launchRoute;
    _launchRoute = null;
    return r;
  }

  Future<void> init() async {
    if (_ready || !Platform.isAndroid) return;
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(android: AndroidInitializationSettings('ic_stat_closer')),
        onDidReceiveNotificationResponse: (r) {
          final p = _routeFor(r);
          if (p != null && p.isNotEmpty) _taps.add(p);
        },
      );
      final launch = await _plugin.getNotificationAppLaunchDetails();
      if (launch?.didNotificationLaunchApp ?? false) {
        final r = launch?.notificationResponse;
        _launchRoute = r == null ? null : _routeFor(r);
      }
      _ready = true;
      await nameChannels(backgroundL10n(await SharedPreferences.getInstance()));
    } on Object catch (e) {
      debugPrint('Notifications unavailable: $e');
    }
  }

  /// Makes the channels, or renames them in another language.
  Future<void> nameChannels(AppLocalizations l10n) async {
    if (!_ready) return;
    _l10n = l10n;
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    for (final c in Channels.all) {
      await android?.createNotificationChannel(
        AndroidNotificationChannel(
          c.id,
          l10n.content(c.name),
          description: l10n.content(c.description ?? ''),
          importance: c.importance,
          playSound: c.playSound,
          vibrationPattern: c.vibrationPattern,
        ),
      );
    }
    // Made in English by MainActivity. Android only takes the new name.
    await android?.createNotificationChannel(
      AndroidNotificationChannel(
        'callkit_incoming_channel_id_v2',
        l10n.content('Incoming calls'),
        importance: Importance.high,
        playSound: false,
        vibrationPattern: Int64List.fromList([0, 1000, 500, 1000, 500]),
      ),
    );
  }

  /// A missed call from [name], with a "Call back" button. From the running
  /// app; the push handler shows the same one when the app is closed.
  Future<void> showMissedCall(String name) => show(
    channel: Channels.chat,
    title: name,
    senderName: name,
    body: _l10n.ntMissedCall,
    route: '/chat',
    // Its own slot: a chat message after it mustn't take "Call back" away.
    id: missedCallNoticeId,
    actions: [AndroidNotificationAction('call_back', _l10n.ntCallBack, showsUserInterface: true)],
  );

  /// "Call back" on a missed call calls; any other tap opens its payload.
  static String? _routeFor(NotificationResponse r) => r.actionId == 'call_back' ? '/call' : r.payload;

  /// Android 13+ POST_NOTIFICATIONS runtime permission.
  Future<bool> requestPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    try {
      return await android?.requestNotificationsPermission() ?? false;
    } on Object catch (e) {
      // A second tap while the system dialog is still opening: that one
      // answers; this one just moves on.
      debugPrint('requestPermission: $e');
      return false;
    }
  }

  /// Removes the partner's chat notification (it shows the message text).
  /// Called when the chat is opened: it's been read, and "after viewing"
  /// messages shouldn't linger in the shade once they're deleted.
  /// Everything this app shows in the shade (signing out: the next
  /// person on this phone mustn't read the last account's messages).
  Future<void> cancelAll() async {
    try {
      await _plugin.cancelAll();
    } on Object catch (e) {
      debugPrint('cancel all notifications: $e');
    }
  }

  Future<void> cancelChat() async {
    try {
      await _plugin.cancel(id: 1007);
      await _plugin.cancel(id: missedCallNoticeId);
      await (await SharedPreferences.getInstance()).remove(plainChatLinesKey);
    } on Object catch (e) {
      debugPrint('cancelChat: $e');
    }
  }

  Future<bool> areEnabled() async {
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    return await android?.areNotificationsEnabled() ?? false;
  }

  Future<void> show({
    required AndroidNotificationChannel channel,
    required String title,
    required String body,
    String? route,
    String? imagePath,
    int? id,
    String? tag,
    List<AndroidNotificationAction>? actions,

    /// Several messages at once: listed, newest last.
    List<String>? lines,
    String? senderName,
  }) async {
    if (!_ready) return;
    final mode = await NotificationPreviews.load();
    final shown = NotificationPreviews.text(mode: mode, title: title, body: body, senderName: senderName, l10n: _l10n);
    final StyleInformation? style = mode != NotificationPreview.full
        ? null
        : imagePath != null && File(imagePath).existsSync()
        ? BigPictureStyleInformation(
            FilePathAndroidBitmap(imagePath),
            largeIcon: FilePathAndroidBitmap(imagePath),
            hideExpandedLargeIcon: true,
          )
        : lines != null && lines.length > 1
        ? InboxStyleInformation([
            for (final l in lines) drawableEmoji(l),
          ], summaryText: _l10n.ntNewMessages(lines.length))
        : null;
    try {
      await _plugin.show(
        // With a tag: id 0, like the server's own push of the same event
        // (Android shows it as id 0 + its type as tag), so one replaces the
        // other instead of both showing.
        id: tag != null ? 0 : id ?? DateTime.now().millisecondsSinceEpoch.remainder(1 << 30),
        title: drawableEmoji(shown.title),
        body: drawableEmoji(shown.body),
        payload: route,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            channel.id,
            _l10n.content(channel.name),
            channelDescription: channel.description,
            importance: channel.importance,
            playSound: channel.playSound,
            enableVibration: channel.enableVibration,
            vibrationPattern: channel.vibrationPattern,
            styleInformation: style,
            color: const Color(0xFFFF6B8A),
            actions: mode == NotificationPreview.full ? actions : null,
            visibility: NotificationVisibility.private,
            tag: tag,
          ),
        ),
      );
    } on Object catch (e) {
      debugPrint('Notification failed: $e');
    }
  }
}
