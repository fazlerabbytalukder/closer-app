import 'dart:io';

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/event_popups.dart';
import 'package:closer_moments/closer_moments.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Calendar reminders set to ring as an alarm ([Countdown.alarm]): this phone
/// rings them itself (packages/closer_moments), so they're on time with no
/// internet and the app closed. The alarm opens its own screen, on the lock
/// screen too, to turn it off or have it ring again later, but never past
/// the event's own time.
abstract final class EventAlarms {
  static final _plugin = FlutterLocalNotificationsPlugin();

  /// Alarms older versions of the app set, as notifications.
  static const _oldIdsKey = 'event_alarm_ids';

  /// Every event still on with an alarm: the ones to ring, and the ones that
  /// rang or began a moment ago.
  @visibleForTesting
  static List<MomentAlarm> plan(List<Countdown> events, DateTime now, {bool h24 = false, AppLocalizations? l10n}) {
    final out = <MomentAlarm>[];
    for (final e in events) {
      if (!e.alarm || e.done) continue;
      MomentAlarm alarm(DateTime begins, DateTime? at) => MomentAlarm(
        moment: EventPopups.keyOf(e, begins),
        at: at,
        begins: begins,
        until: e.hasTime ? begins : DateTime(begins.year, begins.month, begins.day, 23, 59),
        allDay: !e.hasTime,
        backup: at == begins && e.remindMinutesBefore > 0,
        emoji: e.emoji,
        title: e.title,
        detail: EventPopups.detail(e, begins, h24: h24, l10n: l10n),
      );
      final at = e.nextAlarmAt(now);
      // The beginning it rings for: the first one from there on.
      final next = at == null ? null : e.beginsAt(at.subtract(const Duration(minutes: 1)));
      if (next != null) out.add(alarm(next, at));
      final current = e.beginsAt(now, late: EventPopups.late);
      if (current != null && current != next) out.add(alarm(current, null));
    }
    return out;
  }

  /// Sets this phone's alarms and pop-ups to match [events] (all of them, not
  /// only those with an alarm): new and moved ones set, removed ones (and
  /// ones turned off) cancelled, even while ringing.
  static Future<void> sync(
    List<Countdown> events,
    SharedPreferences prefs, {
    DateTime? now,
    PairMode mode = PairMode.couple,
  }) =>
      // One at a time, in order: the last list given is the one that stays.
      _queue = _queue
          .then((_) async {
            final at = now ?? DateTime.now();
            final h24 = await MomentPopups.uses24Hour();
            final l10n = backgroundL10n(prefs);
            await MomentPopups.setAlarms(plan(events, at, h24: h24, l10n: l10n));
            await EventPopups.sync(events, now: at, h24: h24, mode: mode, l10n: l10n);
            await _cancelOld(prefs, at);
          })
          .catchError((Object e) => debugPrint('EventAlarms: $e'));

  static Future<void> _queue = Future.value();

  static Future<void> _cancelOld(SharedPreferences prefs, DateTime now) async {
    final old = prefs.getStringList(_oldIdsKey);
    if (old == null || !Platform.isAndroid) return;
    for (final entry in old) {
      final [id, ms] = [...entry.split('@'), '0'].take(2).map(int.parse).toList();
      // Rung already: cancelling would silence one ringing right now.
      if (ms > 0 && ms <= now.millisecondsSinceEpoch) continue;
      await _plugin.cancel(id: id);
    }
    await prefs.remove(_oldIdsKey);
  }

  /// Asks for what makes the alarm ring on time and loudly: notifications,
  /// and exact alarms (Android 12+; a settings page on some phones). Its
  /// screen needs one more: see askForEventPopups.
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
