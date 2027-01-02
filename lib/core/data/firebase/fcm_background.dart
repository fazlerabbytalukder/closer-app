// FCM handling for Duosy: the background isolate entry point that updates
// the home-screen widget when the partner sends something (plan section 5.3),
// plus a foreground listener doing the same while the app is open.
//
// Server messages (functions/src/common.ts):
// * type=item   data-only, high priority:
//     {type, pairId, itemId, itemType, thumbUrl, caption, senderName, sentAt, silent}
// * type=tap    data-only, high priority:
//     {type, pairId, tapId, kind, message, senderName, sentAt, silent}
// * type=chat   data-only on Android, high priority:
//     {type, title, body, route, pairId, messageId, senderPhoto, silent}
//     shown here as a chat head (bubble) or a plain chat notification.
// * type=unpaired  data-only: clear the widgets.
// * everything else (question, game_turn, countdown, streak_reminder, ...) is
//   a regular notification message with an Android channel id, which Android
//   shows by itself while the app is in the background.
//
// `silent == "1"` means quiet hours or the user's notification preference:
// still update the widget, but don't show a notification.

import 'dart:async';
import 'dart:io';

import 'package:closer_app/core/data/firebase/firebase_setup.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/always_with_me.dart';
import 'package:closer_app/core/services/calls.dart';
import 'package:closer_app/core/services/emoji_support.dart';
import 'package:closer_app/core/services/event_alarms.dart';
import 'package:closer_app/core/services/notification_preview.dart';
import 'package:closer_app/core/services/push_types.dart';
import 'package:closer_app/core/services/usage_metrics.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/features/chat/chat_heads.dart';
import 'package:closer_bubbles/closer_bubbles.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:home_widget/home_widget.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Android notification channels (plan section 13). The server sends to
/// these ids; the app should create them on first launch with the same ids.
abstract final class CloserChannels {
  static const partnerItems = 'partner_items';
  static const taps = 'taps';
  static const dailyQuestion = 'daily_question';
  static const streak = 'streak';
  static const countdowns = 'countdowns';
  static const gameTurns = 'game_turns';
  static const account = 'account';
  static const chat = 'chat';

  static const names = <String, String>{
    chat: 'Chat & goodnights',
    partnerItems: 'Photos, notes & doodles',
    taps: 'Thinking-of-you taps',
    dailyQuestion: 'Daily question',
    streak: 'Streak & plant',
    countdowns: 'Countdowns',
    gameTurns: 'Games',
    account: 'Account & pairing',
  };
}

/// Notification icon (same drawable the app's NotificationService uses).
const _notificationIcon = 'ic_stat_closer';

/// Payload used for local notifications created here; the app routes it.
const _replyPayload = 'closer://reply';

StreamSubscription<RemoteMessage>? _foregroundSub;

/// A server notification that arrived while the app was open. Android shows
/// nothing for it then, so the app shows it as an in-app banner instead.
class ForegroundNotice {
  const ForegroundNotice({required this.title, this.body, this.route, this.action, this.senderName});

  final String title;
  final String? body;

  /// Where tapping "Open" goes (the message's `route` data field), if any.
  final String? route;

  /// The button's label instead of "Open" ("Call back").
  final String? action;
  final String? senderName;
}

final _foregroundNotices = StreamController<ForegroundNotice>.broadcast();

/// Shows an in-app banner from elsewhere in the app (LiveSync's chat notices).
void showForegroundNotice(ForegroundNotice notice) => _foregroundNotices.add(notice);

/// Notification messages received while the app is in the foreground.
Stream<ForegroundNotice> get foregroundNotices => _foregroundNotices.stream;

/// Registers the FCM handlers. Call from `main()` before `runApp()`:
///
/// This does NOT initialise Firebase itself: FirebaseBackend.init() calls
/// [initCloserFirebase] first (see backend_factory.dart).
Future<void> initFirebaseMessaging() async {
  // FCM has no emulator: the demo project can't receive pushes.
  if (useFirebaseEmulator) return;
  FirebaseMessaging.onBackgroundMessage(closerFirebaseBackgroundHandler);
  // In the foreground the background handler doesn't run, so keep the widget
  // in sync here too (no system notification: the open app shows it).
  _foregroundSub ??= FirebaseMessaging.onMessage.listen((m) => handleCloserMessage(m, foreground: true));
}

/// Background isolate entry point. Must stay a top-level function.
@pragma('vm:entry-point')
Future<void> closerFirebaseBackgroundHandler(RemoteMessage message) async {
  try {
    await initCloserFirebase();
  } on Object catch (e) {
    debugPrint('Duosy FCM: Firebase init failed: $e');
  }
  await EmojiSupport.load();
  await handleCloserMessage(message);
}

/// Handles one Duosy message. Never throws.
/// Set while nobody is signed in on this phone: pushes still addressed to
/// the last account (its token outlived the sign-out) are dropped instead of
/// filling the widget, posting chat text or ringing.
const _signedOutKey = 'signed_out_v1';

Future<void> setSignedOutOnThisPhone({required bool signedOut}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    signedOut ? await prefs.setBool(_signedOutKey, true) : await prefs.remove(_signedOutKey);
  } on Object catch (e) {
    debugPrint('signed-out flag: $e');
  }
}

Future<void> handleCloserMessage(RemoteMessage message, {bool foreground = false}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    if (prefs.getBool(_signedOutKey) ?? false) return;
    final data = message.data;
    if (_fromAnotherPair(prefs, data)) return;
    final notify = !foreground && data['silent'] != '1';
    switch (data['type']) {
      case PushTypes.item:
        await _handleItem(data, notify: notify);
      case PushTypes.itemRemoved:
        await _handleItemRemoved('${data['itemId'] ?? ''}');
      case PushTypes.tap:
        await _handleTap(data, notify: notify);
      case PushTypes.chat:
        if (notify) {
          // The app may be closed: say it arrived ("Delivered") from here.
          unawaited(_markDelivered('${data['pairId'] ?? ''}'));
          await _handleChat(data);
        }
      // App open: LiveSync shows the in-app banner from the message itself
      // (it sees it even if the push is late or lost), so nothing here.
      // Showing it from both would banner every message twice.
      case PushTypes.call:
        // Rings even with the app open: the phone's own incoming-call screen.
        await cancelCallNudge();
        await CallRinger.ring(data);
      case PushTypes.callEnd:
        await cancelCallNudge();
        final callId = '${data['callId'] ?? ''}';
        if (callId.isNotEmpty) await CallRinger.stop(callId);
      case PushTypes.callAnswered:
        final callId = '${data['callId'] ?? ''}';
        if (callId.isNotEmpty) await CallRinger.stopUnlessTaken(callId);
      case PushTypes.chatUnsend:
        // Their message is gone: take its text out of the notification.
        await _handleUnsend('${data['messageId'] ?? ''}');
      case PushTypes.callNudge:
      // "is calling you": Android shows it in the background. With the app
      // open the ringing push got here too, so it's said already.
      case PushTypes.unpaired:
        await _handleUnpaired();
      case PushTypes.eventAlarm:
        // App open: LiveSync sets them from the events it watches.
        if (!foreground) await _syncEventAlarms('${data['pairId'] ?? ''}');
      default:
        // They planned something: set its pop-up here, with the app closed.
        if (!foreground && data.containsKey('eventId')) await _syncEventAlarms('${data['pairId'] ?? ''}');
        // Notification messages are shown by Android in the background. In
        // the foreground Android shows nothing, so hand them to the app.
        final title = message.notification?.title;
        if (foreground && data['silent'] != '1' && title != null && title.isNotEmpty) {
          final route = data['route'];
          _foregroundNotices.add(
            ForegroundNotice(
              title: title,
              body: message.notification?.body,
              route: route is String && route.startsWith('/') ? route : null,
            ),
          );
        }
    }
  } on Object catch (e, st) {
    debugPrint('Duosy FCM: failed to handle message: $e\n$st');
  }
}

/// The pair this phone is in, as the app last saw it (null: none known).
const _currentPairKey = 'current_pair_v1';

Future<void> rememberCurrentPair(SharedPreferences prefs, String? pairId) async {
  try {
    if (pairId == null) {
      await prefs.remove(_currentPairKey);
    } else {
      await prefs.setString(_currentPairKey, pairId);
    }
  } on Object catch (e) {
    debugPrint('current pair: $e');
  }
}

/// A widget push (item, tap, unpaired) that arrived late from a pair this
/// phone has left since: it mustn't fill the widget or clear the new pair's.
bool _fromAnotherPair(SharedPreferences prefs, Map<String, dynamic> data) {
  const widgetPushes = {PushTypes.item, PushTypes.itemRemoved, PushTypes.tap, PushTypes.unpaired};
  if (!widgetPushes.contains(data['type'])) return false;
  final forPair = '${data['pairId'] ?? ''}';
  final mine = prefs.getString(_currentPairKey);
  return forPair.isNotEmpty && mine != null && mine != forPair;
}

/// The widget's partner name before a secret admirer's item covered it.
const _nameBeforeSecretKey = 'widget_name_before_secret';

Future<void> _handleItem(Map<String, dynamic> data, {required bool notify}) async {
  final itemId = '${data['itemId'] ?? ''}';
  final thumbUrl = '${data['thumbUrl'] ?? ''}';
  if (itemId.isEmpty || thumbUrl.isEmpty) return;
  final sentAt = '${data['sentAt'] ?? DateTime.now().millisecondsSinceEpoch}';
  final senderName = '${data['senderName'] ?? ''}';
  final caption = '${data['caption'] ?? ''}';
  final itemType = '${data['itemType'] ?? 'photo'}';

  // Ignore out-of-order deliveries of older items.
  final previousSentAt = int.tryParse(await _read(WidgetKeys.latestSentAt) ?? '');
  final thisSentAt = int.tryParse(sentAt) ?? 0;
  // Or it takes the place of one the sender took back.
  final replaces = '${data['replaces'] ?? ''}';
  final isNewest =
      previousSentAt == null ||
      thisSentAt >= previousSentAt ||
      (replaces.isNotEmpty && (await _read(WidgetKeys.latestPath) ?? '').contains('latest_$replaces.'));
  if (replaces.isNotEmpty) await _forgetItemNotice(replaces);

  final dir = Directory('${(await getApplicationSupportDirectory()).path}/widget');
  await dir.create(recursive: true);
  final file = File('${dir.path}/latest_$itemId.jpg');
  if (!file.existsSync()) {
    // A weak connection: still say it arrived (without the picture); the
    // widget catches up when the app next syncs.
    try {
      await _download(thumbUrl, file);
    } on Object catch (e) {
      debugPrint('Duosy FCM: thumbnail download failed: $e');
    }
  }

  if (isNewest && file.existsSync()) {
    final previousPath = await _read(WidgetKeys.latestPath);
    await HomeWidget.saveWidgetData<String>(WidgetKeys.latestPath, file.path);
    await HomeWidget.saveWidgetData<String>(WidgetKeys.latestType, itemType);
    await HomeWidget.saveWidgetData<String>(WidgetKeys.latestCaption, caption);
    await HomeWidget.saveWidgetData<String>(WidgetKeys.latestSentAt, sentAt);
    // The name the app wrote is the nickname you gave them: keep it. A
    // secret item shows the admirer instead, and the next plain one puts
    // the name back.
    final shown = await _read(WidgetKeys.partnerName) ?? '';
    final prefs = await SharedPreferences.getInstance();
    final l10n = backgroundL10n(prefs);
    if (data['secret'] == '1') {
      if (shown.isNotEmpty && !_isAdmirer(shown)) await prefs.setString(_nameBeforeSecretKey, shown);
      await HomeWidget.saveWidgetData<String>(WidgetKeys.partnerName, l10n.ntAdmirer);
    } else if (shown.isEmpty || _isAdmirer(shown)) {
      final name = prefs.getString(_nameBeforeSecretKey) ?? senderName;
      if (name.isNotEmpty) await HomeWidget.saveWidgetData<String>(WidgetKeys.partnerName, name);
    }
    await HomeWidget.saveWidgetData<bool>(WidgetKeys.paired, true);
    await WidgetBridge.recordDataUpdate();
    await HomeWidget.updateWidget(qualifiedAndroidName: WidgetReceivers.partnerPhoto);
    if (itemType == 'photo') {
      final sent = int.tryParse(sentAt);
      unawaited(UsageMetrics.instance.photoReady(sent == null ? null : DateTime.fromMillisecondsSinceEpoch(sent)));
    }
    if (previousPath != null && previousPath.isNotEmpty && previousPath != file.path) {
      try {
        final old = File(previousPath);
        if (old.existsSync()) await old.delete();
      } on Object catch (_) {}
    }
  }

  if (notify && await claimNotice(notifiedItemKey, itemId)) {
    final l10n = await _l10n();
    final name = senderName.isEmpty ? l10n.ntPerson : senderName;
    await _show(
      id: 1001, // the running app's slot for this notification too
      channelId: CloserChannels.partnerItems,
      title: data['secret'] == '1' ? l10n.ntAdmirerSent(itemType) : l10n.ntSent(itemType, name),
      body: caption.isNotEmpty ? caption : '${l10n.ntOnHome} ${(await _mode()).emoji}',
      senderName: data['secret'] == '1' ? l10n.ntAdmirer : name,
      remotePreview: NotificationPreview.parse(data['notificationPreview']),
      bigPicturePath: file.existsSync() ? file.path : null,
      // Soft: default importance, no vibration.
      vibrate: false,
    );
  }
}

/// The sender took back the photo on the widget and sent nothing before it.
Future<void> _handleItemRemoved(String itemId) async {
  if (itemId.isEmpty) return;
  await _forgetItemNotice(itemId);
  final path = await _read(WidgetKeys.latestPath) ?? '';
  if (!path.contains('latest_$itemId.')) return;
  await HomeWidget.saveWidgetData<String>(WidgetKeys.latestPath, '');
  await HomeWidget.saveWidgetData<String>(WidgetKeys.latestCaption, '');
  await HomeWidget.saveWidgetData<String>(WidgetKeys.latestSentAt, '');
  await WidgetBridge.recordDataUpdate();
  await HomeWidget.updateWidget(qualifiedAndroidName: WidgetReceivers.partnerPhoto);
  try {
    final old = File(path);
    if (old.existsSync()) await old.delete();
  } on Object catch (_) {}
}

/// Its "sent you a photo" notification goes too, if it's still up.
Future<void> _forgetItemNotice(String itemId) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  if (prefs.getString(notifiedItemKey) != itemId) return;
  try {
    // As cancelCallNudge: works from either isolate without initialising.
    await FlutterLocalNotificationsPlugin().cancel(id: 1001);
  } on Object catch (e) {
    debugPrint('Duosy FCM: cancel item notice: $e');
  }
}

Future<void> _handleTap(Map<String, dynamic> data, {required bool notify}) async {
  final until = DateTime.now().add(const Duration(hours: 1));
  await HomeWidget.saveWidgetData<String>(WidgetKeys.heartUntil, '${until.millisecondsSinceEpoch}');
  final l10n = await _l10n();
  final kind = TapKind.byId('${data['kind'] ?? 'heart'}');
  final mode = await _mode();
  await HomeWidget.saveWidgetData<String>(WidgetKeys.tapEmoji, kind.emojiFor(mode));
  final senderName = '${data['senderName'] ?? ''}';
  // Only when the widget has no name yet: over a secret admirer's photo it
  // shows "Secret admirer", and a tap mustn't give that away.
  if (senderName.isNotEmpty && (await _read(WidgetKeys.partnerName) ?? '').isEmpty) {
    await HomeWidget.saveWidgetData<String>(WidgetKeys.partnerName, senderName);
  }
  await HomeWidget.updateWidget(qualifiedAndroidName: WidgetReceivers.partnerPhoto);
  // "Always with me" says it too, for a day, with the app closed (its own
  // line comes back by itself after that).
  final shown = await _read(WidgetKeys.partnerName) ?? '';
  final who = shown.isNotEmpty && !_isAdmirer(shown) ? shown : (senderName.isEmpty ? l10n.ntPerson : senderName);
  final sentAt = int.tryParse('${data['sentAt'] ?? ''}') ?? DateTime.now().millisecondsSinceEpoch;
  await HomeWidget.saveWidgetData<String>(WidgetKeys.alwaysMessage, kind.saidBy(who, l10n, mode));
  await HomeWidget.saveWidgetData<String>(
    WidgetKeys.alwaysMessageUntil,
    '${sentAt + AlwaysWithMe.tapShownFor.inMilliseconds}',
  );
  await WidgetBridge.recordDataUpdate();
  await HomeWidget.updateWidget(qualifiedAndroidName: WidgetReceivers.alwaysWithMe);
  if (notify && await claimNotice(notifiedTapKey, '${data['tapId'] ?? ''}')) {
    final name = senderName.isEmpty ? l10n.ntPerson : senderName;
    await _show(
      id: 1002, // one tap notification at a time, the running app's slot too
      channelId: CloserChannels.taps,
      title: kind.saidBy(name, l10n, mode),
      body: l10n.ntTapBack,
      senderName: name,
      remotePreview: NotificationPreview.parse(data['notificationPreview']),
      importance: Importance.high,
      vibrationPattern: Int64List.fromList([0, 80, 120, 80]),
      playSound: false,
    );
  }
}

/// Writes "Delivered" for a chat push that reached a closed app. Waits for
/// sign-in to come back in the background isolate; quiet on failure.
Future<void> _markDelivered(String pairId) async {
  if (pairId.isEmpty) return;
  try {
    final auth = FirebaseAuth.instance;
    final user =
        auth.currentUser ??
        await auth.authStateChanges().firstWhere((u) => u != null).timeout(const Duration(seconds: 10));
    if (user == null) return;
    await FirebaseFirestore.instance.doc('pairs/$pairId/chatState/${user.uid}').set({
      'deliveredAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  } on Object catch (e) {
    debugPrint('Duosy FCM: delivered failed: $e');
  }
}

/// Clears the "is calling you" notification (the server's nudgeCall;
/// Android posts it with id 0 and this tag) once the call rings or ends.
Future<void> cancelCallNudge() async {
  try {
    await FlutterLocalNotificationsPlugin().cancel(id: 0, tag: PushTypes.callNudge);
  } on Object catch (e) {
    debugPrint('Duosy FCM: cancel nudge failed: $e');
  }
}

/// The "Call back" button on a missed call notification (see
/// NotificationService for what a tap on it does).
const callBackAction = 'call_back';

/// A missed call: a plain notification with "Call back", never a chat head.
/// Push handler (background isolate) only: the running app uses
/// NotificationService.showMissedCall.
Future<void> showMissedCallNotification(String name, {NotificationPreview? remotePreview}) async {
  final l10n = await _l10n();
  await _show(
    id: missedCallNoticeId, // its own slot: a later chat line mustn't replace it
    channelId: CloserChannels.chat,
    title: name,
    senderName: name,
    remotePreview: remotePreview,
    body: l10n.ntMissedCall,
    importance: Importance.high,
    payload: '/chat',
    actions: [AndroidNotificationAction(callBackAction, l10n.ntCallBack, showsUserInterface: true)],
  );
}

/// Which message the plain chat notification (no chat head) shows.
const _plainChatIdKey = 'plain_chat_notice_id';

/// Records which message the plain chat notification shows (so unsending it
/// can take the notification down). Also used by the running app.
Future<void> rememberPlainChatNotice(SharedPreferences prefs, String messageId) =>
    prefs.setString(_plainChatIdKey, messageId);

/// The chat message (or missed call) last announced on this phone.
const _announcedChatKey = 'announced_chat_id';

/// True the first time [messageId] is announced on this phone. With the app
/// in the background but still running, both the push handler and the app's
/// own listener see a new message: whichever comes second stays quiet, so
/// it sounds once (a chat head already de-duplicates; a plain notification
/// and a missed call didn't).
Future<bool> claimChatNotice(String messageId) async {
  if (messageId.isEmpty) return true;
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  if (prefs.getString(_announcedChatKey) == messageId) return false;
  await prefs.setString(_announcedChatKey, messageId);
  return true;
}

/// Shared with the running app's LiveSync: the partner's latest item and
/// tap already announced on this phone.
const notifiedItemKey = 'notified_item';
const notifiedTapKey = 'notified_tap';

/// True the first time [id] is announced under [key] on this phone: the push
/// handler and the running app both see a new item or tap, and only the
/// first one to get here shows it.
Future<bool> claimNotice(String key, String id) async {
  if (id.isEmpty) return true;
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  if (prefs.getString(key) == id) return false;
  await prefs.setString(key, id);
  return true;
}

/// Adds [text] (message [id]) to the plain chat notification's lines and
/// returns them. Shared by the push handler and the running app.
Future<List<String>> addPlainChatLine(SharedPreferences prefs, String id, String text) async {
  await prefs.reload();
  if (NotificationPreviews.read(prefs) != NotificationPreview.full) {
    await clearPlainChatLines(prefs);
    return const [];
  }
  final lines = [...?prefs.getStringList(plainChatLinesKey), '$id\t$text'];
  final kept = lines.length > 6 ? lines.sublist(lines.length - 6) : lines;
  await prefs.setStringList(plainChatLinesKey, kept);
  return [for (final l in kept) l.substring(l.indexOf('\t') + 1)];
}

/// The chat was opened (or its notification taken down): start afresh.
Future<void> clearPlainChatLines(SharedPreferences prefs) => prefs.remove(plainChatLinesKey);

Future<void> _handleUnsend(String messageId) async {
  if (messageId.isEmpty) return;
  if (await ChatBubbles.unsend(messageId)) return;
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  final inLines = (prefs.getStringList(plainChatLinesKey) ?? const []).any((l) => l.startsWith('$messageId\t'));
  if (prefs.getString(_plainChatIdKey) != messageId && !inLines) return;
  await prefs.remove(_plainChatIdKey);
  await clearPlainChatLines(prefs);
  try {
    await FlutterLocalNotificationsPlugin().cancel(id: 1007);
  } on Object catch (e) {
    debugPrint('Duosy FCM: cancel chat notice failed: $e');
  }
}

Future<void> _handleChat(Map<String, dynamic> data) async {
  final title = '${data['title'] ?? (await _l10n()).ntPerson}';
  final body = '${data['body'] ?? ''}';
  if (!await claimChatNotice('${data['messageId'] ?? ''}')) return;
  if (data['callBack'] == '1') {
    await cancelCallNudge();
    return await showMissedCallNotification(
      title,
      remotePreview: NotificationPreview.parse(data['notificationPreview']),
    );
  }
  final prefs = await SharedPreferences.getInstance();
  final remotePreview = NotificationPreview.parse(data['notificationPreview']);
  final bubbled =
      remotePreview == NotificationPreview.full &&
      await ChatHeads.notify(
        prefs,
        name: title,
        photo: '${data['senderPhoto'] ?? ''}',
        message: body,
        messageId: '${data['messageId'] ?? ''}',
      );
  if (bubbled) return;
  await rememberPlainChatNotice(prefs, '${data['messageId'] ?? ''}');
  await _show(
    id: 1007, // same slot as the in-app chat notification
    channelId: CloserChannels.chat,
    title: title,
    body: body,
    senderName: title,
    remotePreview: remotePreview,
    importance: Importance.high,
    payload: '/chat',
    lines: await addPlainChatLine(prefs, '${data['messageId'] ?? ''}', body),
  );
}

Future<void> _handleUnpaired() async {
  // The chat head and its conversation shortcut with them go too.
  try {
    await ChatBubbles.dismiss();
  } on Object catch (e) {
    debugPrint('Duosy FCM: bubbles dismiss failed: $e');
  }
  // The pair's alarms would otherwise ring (over silent mode) until the app
  // is next opened.
  try {
    await _ensurePlugin();
    await EventAlarms.sync(const <Countdown>[], await SharedPreferences.getInstance());
  } on Object catch (e) {
    debugPrint('Duosy FCM: clearing alarms failed: $e');
  }
  final previousPath = await _read(WidgetKeys.latestPath);
  await HomeWidget.saveWidgetData<bool>(WidgetKeys.paired, false);
  for (final key in [
    WidgetKeys.latestPath,
    WidgetKeys.latestType,
    WidgetKeys.latestCaption,
    WidgetKeys.latestSentAt,
    WidgetKeys.heartUntil,
    WidgetKeys.partnerName,
    WidgetKeys.partnerMood,
    WidgetKeys.tapEmoji,
    WidgetKeys.lastMetAt,
    WidgetKeys.alwaysPhotoPath,
    WidgetKeys.alwaysMessage,
  ]) {
    await HomeWidget.saveWidgetData<String>(key, '');
  }
  await WidgetBridge.recordDataUpdate();
  for (final receiver in WidgetReceivers.all) {
    await HomeWidget.updateWidget(qualifiedAndroidName: receiver);
  }
  if (previousPath != null && previousPath.isNotEmpty) {
    try {
      final old = File(previousPath);
      if (old.existsSync()) await old.delete();
    } on Object catch (_) {}
  }
}

Future<String?> _read(String key) async {
  try {
    final v = await HomeWidget.getWidgetData<Object>(key);
    return v?.toString();
  } on Object catch (_) {
    return null;
  }
}

Future<void> _download(String url, File target) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  try {
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close().timeout(const Duration(seconds: 30));
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${response.statusCode}', uri: Uri.parse(url));
    }
    final tmp = File('${target.path}.part');
    try {
      await response.pipe(tmp.openWrite());
      await tmp.rename(target.path);
    } on Object {
      if (tmp.existsSync()) await tmp.delete();
      rethrow;
    }
  } finally {
    client.close();
  }
}

final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
bool _pluginReady = false;

/// Background isolate only: the main isolate initialises the plugin itself
/// (with its tap callback), so we never re-initialise there.
Future<void> _ensurePlugin() async {
  if (_pluginReady) return;
  await _plugin.initialize(
    settings: const InitializationSettings(android: AndroidInitializationSettings(_notificationIcon)),
  );
  _pluginReady = true;
}

/// Couple or best friends, as the app last told the widgets.
/// The app's language, from what it saved (this isolate has no screen).
Future<AppLocalizations> _l10n() async => backgroundL10n(await SharedPreferences.getInstance());

/// The widget shows a secret admirer's item, not the partner's name.
bool _isAdmirer(String shown) =>
    shown.toLowerCase().contains('secret admirer') ||
    AppLanguage.values.any((l) => lookupAppLocalizations(l.locale).ntAdmirer == shown);

Future<PairMode> _mode() async => PairMode.parse(await _read(WidgetKeys.mode));

/// Sets this phone's calendar alarms and pop-ups from the pair's events, with the
/// app closed (the partner added or moved one).
Future<void> _syncEventAlarms(String pairId) async {
  if (pairId.isEmpty || FirebaseAuth.instance.currentUser == null) return;
  try {
    final q = await FirebaseFirestore.instance.collection('pairs/$pairId/countdowns').get();
    await _ensurePlugin();
    await EventAlarms.sync(
      [for (final d in q.docs) Countdown.fromJson(d.id, d.data())],
      await SharedPreferences.getInstance(),
      mode: await _mode(),
    );
  } on Object catch (e) {
    debugPrint('Duosy FCM: event alarms failed: $e');
  }
}

Future<void> _show({
  required int id,
  required String channelId,
  required String title,
  required String body,
  String? bigPicturePath,
  Importance importance = Importance.defaultImportance,
  bool vibrate = true,
  Int64List? vibrationPattern,
  bool playSound = true,
  String payload = _replyPayload,
  List<AndroidNotificationAction>? actions,
  List<String>? lines,
  String? senderName,
  NotificationPreview? remotePreview,
}) async {
  try {
    await _ensurePlugin();
    final l10n = await _l10n();
    final mode = NotificationPreviews.stricter(await NotificationPreviews.load(), remotePreview);
    final shown = NotificationPreviews.text(mode: mode, title: title, body: body, senderName: senderName, l10n: l10n);
    final details = AndroidNotificationDetails(
      channelId,
      l10n.content(CloserChannels.names[channelId] ?? channelId),
      icon: _notificationIcon,
      importance: importance,
      priority: importance == Importance.high ? Priority.high : Priority.defaultPriority,
      enableVibration: vibrate,
      vibrationPattern: vibrationPattern,
      playSound: playSound,
      category: AndroidNotificationCategory.social,
      actions: mode == NotificationPreview.full ? actions : null,
      visibility: NotificationVisibility.private,
      styleInformation: mode != NotificationPreview.full
          ? null
          : bigPicturePath != null
          ? BigPictureStyleInformation(FilePathAndroidBitmap(bigPicturePath), hideExpandedLargeIcon: true)
          : lines != null && lines.length > 1
          ? InboxStyleInformation([
              for (final l in lines) drawableEmoji(l),
            ], summaryText: l10n.ntNewMessages(lines.length))
          : null,
    );
    await _plugin.show(
      id: id,
      title: drawableEmoji(shown.title),
      body: drawableEmoji(shown.body),
      notificationDetails: NotificationDetails(android: details),
      payload: payload,
    );
  } on Object catch (e) {
    debugPrint('Duosy FCM: local notification failed: $e');
  }
}
