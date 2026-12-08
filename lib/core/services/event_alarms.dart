import 'dart:io';

import 'package:closer_app/core/models/models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show Color;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

/// Calendar reminders set to ring as an alarm ([Countdown.alarm]): this phone
/// schedules them itself, so they ring on time with no internet, and keep
/// ringing (the alarm sound, over silent mode) until stopped or opened.
abstract final class EventAlarms {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static const _idsKey = 'event_alarm_ids';
  static String? _lastSig;

  /// Its own channel: alarm sound and volume, high importance.
  static final channel = AndroidNotificationChannel(
    'event_alarms',
    'Calendar alarms',
    description: 'Reminders you set to ring as an alarm',
    importance: Importance.max,
    sound: const UriAndroidNotificationSound('content://settings/system/alarm_alert'),
    audioAttributesUsage: AudioAttributesUsage.alarm,
    vibrationPattern: Int64List.fromList([0, 800, 600, 800, 600]),
  );

  /// Android's FLAG_INSISTENT: the sound repeats until it's dealt with.
  static const _insistent = 4;

  /// How far ahead alarms are set (they're set again as the app runs).
  static const horizon = Duration(days: 62);

  /// At most this many at once (Android caps alarms per app).
  static const maxAlarms = 40;

  /// The alarms to set: id → (when, event), soonest first.
  @visibleForTesting
  static List<(int, DateTime, Countdown)> plan(List<Countdown> events, DateTime now) {
    final due = <(int, DateTime, Countdown)>[
      for (final e in events)
        if (e.nextAlarmAt(now) case final at? when at.difference(now) <= horizon) (idFor(e.id), at, e),
    ]..sort((a, b) => a.$2.compareTo(b.$2));
    return due.take(maxAlarms).toList();
  }

  /// A stable notification id per event, apart from the app's other ids.
  static int idFor(String eventId) {
    var h = 0;
    for (final c in eventId.codeUnits) {
      h = (h * 31 + c) & 0x0FFFFFFF;
    }
    return 0x50000000 + h;
  }

  /// Sets this phone's alarms to match [events]: new and moved ones set,
  /// removed ones (and ones turned off) cancelled.
  static Future<void> sync(List<Countdown> events, SharedPreferences prefs, {DateTime? now}) {
    // One at a time: two at once would cancel each other's alarms.
    return _queue = _queue.then((_) => _sync(events, prefs, now: now)).catchError((Object e) {
      debugPrint('EventAlarms: $e');
    });
  }

  static Future<void> _queue = Future.value();

  static Future<void> _sync(List<Countdown> events, SharedPreferences prefs, {DateTime? now}) async {
    if (!Platform.isAndroid) return;
    final at = now ?? DateTime.now();
    final wanted = plan(events, at);
    // Same alarms as last time (another field of an event changed): nothing to do.
    // Exact alarms allowed since: set again, on the minute this time.
    final onTime = await canRingOnTime();
    final sig = [
      'exact:$onTime',
      for (final (id, ringAt, e) in wanted) '$id@${ringAt.millisecondsSinceEpoch}:${e.title}${e.emoji}',
    ].join(',');
    if (sig == _lastSig) return;
    _lastSig = sig;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      await android?.createNotificationChannel(channel);
      // The app closed may have set them meanwhile (a push): read afresh.
      await prefs.reload();
      final old = prefs.getStringList(_idsKey) ?? const [];
      for (final entry in old) {
        final [id, ms] = [...entry.split('@'), '0'].take(2).map(int.parse).toList();
        // Rung already: cancelling would silence an alarm ringing right now.
        if (ms > 0 && ms <= at.millisecondsSinceEpoch) continue;
        await _plugin.cancel(id: id);
      }
      if (wanted.isEmpty) {
        await prefs.remove(_idsKey);
        return;
      }
      final exact = await android?.canScheduleExactNotifications() ?? false;
      for (final (id, ringAt, e) in wanted) {
        await _plugin.zonedSchedule(
          id: id,
          scheduledDate: tz.TZDateTime.from(ringAt.toUtc(), tz.UTC),
          // Without the exact-alarm permission Android may ring a few minutes late.
          androidScheduleMode: exact ? AndroidScheduleMode.alarmClock : AndroidScheduleMode.inexactAllowWhileIdle,
          title: '${e.emoji} ${e.title}',
          body: describe(e, ringAt),
          payload: '/calendar',
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              icon: 'ic_stat_closer',
              importance: Importance.max,
              priority: Priority.max,
              category: AndroidNotificationCategory.alarm,
              audioAttributesUsage: AudioAttributesUsage.alarm,
              sound: channel.sound,
              vibrationPattern: channel.vibrationPattern,
              additionalFlags: Int32List.fromList([_insistent]),
              visibility: NotificationVisibility.public,
              // It stops by itself after a while if nobody's there.
              timeoutAfter: const Duration(minutes: 10).inMilliseconds,
              color: const Color(0xFF7C5CFC),
              actions: const [AndroidNotificationAction('stop_alarm', 'Stop')],
            ),
          ),
        );
      }
      await prefs.setStringList(_idsKey, [for (final w in wanted) '${w.$1}@${w.$2.millisecondsSinceEpoch}']);
    } on Object catch (e) {
      // Tried again on the next change.
      _lastSig = null;
      debugPrint('EventAlarms: $e');
    }
  }

  /// "Starts at 7:00 PM" / "Starting now" / "Tomorrow" (the alarm's text).
  @visibleForTesting
  static String describe(Countdown e, DateTime when) {
    final m = e.remindMinutesBefore;
    if (!e.hasTime) {
      // Rounded up: the evening before (a picked time) is "Tomorrow".
      final days = (m + Countdown.minutesPerDay - 1) ~/ Countdown.minutesPerDay;
      return days <= 0 ? 'Today' : (days == 1 ? 'Tomorrow' : 'In $days days');
    }
    if (m <= 0) return 'Starting now';
    final start = when.add(Duration(minutes: m));
    final sameDay = start.year == when.year && start.month == when.month && start.day == when.day;
    final time = DateFormat.jm().format(start);
    return sameDay ? 'Starts at $time' : 'Starts ${DateFormat.MMMd().format(start)}, $time';
  }

  /// Asks for what makes the alarm ring on time and loudly: notifications,
  /// and exact alarms (Android 12+; a settings page on some phones).
  /// Whether alarms ring on the minute (Android 14+ denies exact alarms
  /// until the user allows them; without that they may ring late).
  static Future<bool> canRingOnTime() async {
    if (!Platform.isAndroid) return true;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      return await android?.canScheduleExactNotifications() ?? true;
    } on Object catch (_) {
      return true;
    }
  }

  static Future<void> requestPermissions() async {
    if (!Platform.isAndroid) return;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      await android?.requestNotificationsPermission();
      if (!(await android?.canScheduleExactNotifications() ?? true)) {
        await android?.requestExactAlarmsPermission();
      }
    } on Object catch (e) {
      debugPrint('EventAlarms permission: $e');
    }
  }
}
