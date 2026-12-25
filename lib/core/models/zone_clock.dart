import 'package:flutter/foundation.dart';
import 'package:timezone/data/latest_10y.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Days and times in a named timezone ("Asia/Dhaka"), for what the server
/// counts in the pair's timezone (streak days, the miss meter) or a
/// schedule's. The two partners may live in different timezones, and the
/// device's own date is then a day off for one of them part of the time.

bool _loaded = false;

tz.Location? _location(String name) {
  if (!_loaded) {
    tzdata.initializeTimeZones();
    _loaded = true;
  }
  try {
    return tz.getLocation(name);
  } on Object catch (e) {
    debugPrint('zone_clock: unknown timezone $name: $e');
    return null;
  }
}

/// The wall-clock time in [timezone] at [at] (default now), as a plain
/// DateTime whose fields are that zone's. The device's time when the zone
/// is unknown.
DateTime wallClockIn(String timezone, [DateTime? at]) {
  final now = at ?? DateTime.now();
  final loc = _location(timezone);
  if (loc == null) return now;
  final t = tz.TZDateTime.from(now, loc);
  return DateTime(t.year, t.month, t.day, t.hour, t.minute, t.second);
}

/// Calendar days from [from]'s date to [to]'s (negative if earlier). On UTC
/// dates: a local midnight-to-midnight span is 23 h across the spring clock
/// change, which `Duration.inDays` would round down.
int daysBetween(DateTime from, DateTime to) =>
    DateTime.utc(to.year, to.month, to.day).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

/// "128" over "days together". The first day is "Day 1", not "0 days":
/// something has begun, and the streak beside it says 1 as well.
class DayTally {
  const DayTally(this.days, this.of);

  /// Whole days since it began (0 on the day itself).
  final int days;

  /// What is counted: "together", "on Duosy".
  final String of;

  /// The big number.
  String get big => days <= 0 ? 'Day 1' : '$days';

  /// The words under it.
  String get words => days <= 0 ? of : 'day${days == 1 ? '' : 's'} $of';
}

/// The Sunday [day]'s week starts on, at midnight. Weeks start on Sunday
/// everywhere in the app (calendar, streak, date goals, insights), as they do
/// in the date picker.
DateTime startOfWeek(DateTime day) => DateTime(day.year, day.month, day.day - day.weekday % 7);

/// yyyy-mm-dd of [d]'s fields.
String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Today (yyyy-mm-dd) in [timezone].
String todayKeyIn(String timezone, [DateTime? at]) => dayKey(wallClockIn(timezone, at));

/// How long until the day ends in [timezone].
Duration untilMidnightIn(String timezone, [DateTime? at]) {
  final now = at ?? DateTime.now();
  final loc = _location(timezone);
  if (loc == null) return DateTime(now.year, now.month, now.day + 1).difference(now);
  final t = tz.TZDateTime.from(now, loc);
  return tz.TZDateTime(loc, t.year, t.month, t.day + 1).difference(t);
}

/// The instant of [year]-[month]-[day] [hour]:[minute] wall-clock time in
/// [timezone], as a device-local DateTime.
DateTime instantIn(String timezone, int year, int month, int day, int hour, int minute) {
  final loc = _location(timezone);
  if (loc == null) return DateTime(year, month, day, hour, minute);
  return tz.TZDateTime(loc, year, month, day, hour, minute).toLocal();
}

/// A yyyy-mm-dd key as a local date (midnight), or null.
DateTime? parseDayKey(Object? key) {
  if (key is! String) return null;
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(key);
  if (m == null) return null;
  return DateTime(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
}

/// What the clock shows in [timezone] at [instant], or null when it shows
/// the same as this phone's (same zone, or the zone isn't known yet: 'UTC'
/// is what a profile has before the app reports its zone, and a name this
/// phone doesn't know can't be shown).
DateTime? otherWallClock(DateTime instant, String timezone) {
  if (timezone.isEmpty || timezone == 'UTC' || _location(timezone) == null) return null;
  final theirs = wallClockIn(timezone, instant);
  final l = instant.toLocal();
  final mine = DateTime(l.year, l.month, l.day, l.hour, l.minute, l.second);
  return theirs == mine ? null : theirs;
}
