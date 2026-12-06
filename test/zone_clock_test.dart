import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // 2026-12-06 02:00 UTC: still Dec 5 in New York, already Dec 6 in Dhaka.
  final at = DateTime.utc(2026, 12, 6, 2);

  test('today in a timezone, not the device', () {
    expect(todayKeyIn('America/New_York', at), '2026-12-05');
    expect(todayKeyIn('Asia/Dhaka', at), '2026-12-06');
    expect(todayKeyIn('Not/AZone', at), dayKey(at.toLocal()), reason: 'unknown zone: the device');
  });

  test('time left in the day, in that timezone', () {
    // Dhaka is UTC+6: 08:00 there, 16 hours to go.
    expect(untilMidnightIn('Asia/Dhaka', at), const Duration(hours: 16));
    // New York is UTC-5: 21:00 there, 3 hours to go.
    expect(untilMidnightIn('America/New_York', at), const Duration(hours: 3));
  });

  test('a wall-clock time in a timezone is one instant', () {
    final t = instantIn('Europe/London', 2026, 12, 4, 21, 0);
    expect(t.toUtc(), DateTime.utc(2026, 12, 4, 21));
    final d = instantIn('Asia/Dhaka', 2026, 12, 5, 3, 0);
    expect(d.toUtc(), DateTime.utc(2026, 12, 4, 21));
  });

  test('day keys parse to a local date', () {
    expect(parseDayKey('2026-12-25'), DateTime(2026, 12, 25));
    expect(parseDayKey('25/12/2026'), isNull);
    expect(parseDayKey(null), isNull);
  });

  test('an all-day event keeps its day for the partner (dateKey wins)', () {
    // Saved in Dhaka: local midnight Dec 25 there is Dec 24 18:00 UTC.
    final e = Countdown.fromJson('e', {
      'title': 'Xmas',
      'date': DateTime.utc(2026, 12, 24, 18).millisecondsSinceEpoch,
      'dateKey': '2026-12-25',
      'endDateKey': '2026-12-27',
      'hasTime': false,
    });
    expect(e.date, DateTime(2026, 12, 25));
    expect(e.endDate, DateTime(2026, 12, 27));
  });

  test('an event with a time stays a moment', () {
    final ms = DateTime.utc(2026, 12, 24, 18).millisecondsSinceEpoch;
    final e = Countdown.fromJson('e', {'title': 'Call', 'date': ms, 'dateKey': '2026-12-25', 'hasTime': true});
    expect(e.date, DateTime.fromMillisecondsSinceEpoch(ms));
  });

  test('a to-do due day comes from its key', () {
    final t = Todo.fromJson('t', {
      'text': 'Book',
      'due': DateTime.utc(2026, 12, 24, 18).millisecondsSinceEpoch,
      'dueKey': '2026-12-25',
    });
    expect(t.due, DateTime(2026, 12, 25));
  });

  group('game schedule set in another timezone', () {
    // Friday 21:00 in London.
    const s = GameSchedule(enabled: true, hour: 21, timezone: 'Europe/London');

    test('the next run is that moment', () {
      // Thursday Dec 3, noon UTC.
      final next = s.nextRun(DateTime.utc(2026, 12, 3, 12));
      expect(next!.toUtc(), DateTime.utc(2026, 12, 4, 21));
    });

    test('shown in the device time it is the same moment', () {
      final local = s.inDeviceTime(DateTime.utc(2026, 12, 3, 12));
      final moment = instantIn('Europe/London', 2026, 12, 4, 21, 0);
      expect(local.timezone, isNull);
      expect(local.days, {moment.weekday % 7});
      expect((local.hour, local.minute), (moment.hour, moment.minute));
    });

    test('today already ran there: next week', () {
      const ran = GameSchedule(enabled: true, hour: 21, timezone: 'Europe/London', lastRunKey: '2026-12-04');
      final next = ran.nextRun(DateTime.utc(2026, 12, 4, 10));
      expect(next!.toUtc(), DateTime.utc(2026, 12, 11, 21));
    });
  });
}
