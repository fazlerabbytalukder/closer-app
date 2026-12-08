import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/event_alarms.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 7, 12);
  Countdown event({
    String id = 'e',
    DateTime? date,
    bool hasTime = true,
    int remind = 30,
    bool alarm = true,
    bool yearly = false,
    bool done = false,
  }) => Countdown(
    id: id,
    title: 'Dinner',
    date: date ?? DateTime(2026, 12, 7, 19),
    createdBy: 'a',
    hasTime: hasTime,
    remindMinutesBefore: remind,
    alarm: alarm,
    repeatsYearly: yearly,
    done: done,
  );

  group('when the alarm rings', () {
    test('at the reminder moment, before a timed event', () {
      expect(event().nextAlarmAt(now), DateTime(2026, 12, 7, 18, 30));
      expect(event(remind: 0).nextAlarmAt(now), DateTime(2026, 12, 7, 19));
    });

    test('a custom moment (1 day 3 hours before)', () {
      final e = event(date: DateTime(2026, 12, 10, 19), remind: 27 * 60);
      expect(e.nextAlarmAt(now), DateTime(2026, 12, 9, 16));
    });

    test('all-day events ring in the morning, days before', () {
      final e = event(date: DateTime(2026, 12, 12), hasTime: false, remind: 2 * Countdown.minutesPerDay);
      expect(e.nextAlarmAt(now), DateTime(2026, 12, 10, Countdown.alarmHourAllDay));
    });

    test('made after its reminder moment: rings when it starts', () {
      // "8 PM, 1 hour before", added at 7:30 PM.
      final late = event(date: DateTime(2026, 12, 7, 20), remind: 60);
      expect(late.nextAlarmAt(DateTime(2026, 12, 7, 19, 30)), DateTime(2026, 12, 7, 20));
      expect(late.nextAlarmAt(DateTime(2026, 12, 7, 20, 1)), isNull);
    });

    test('not when off, done or passed; a yearly one moves to next year', () {
      expect(event(alarm: false).nextAlarmAt(now), isNull);
      expect(event(done: true).nextAlarmAt(now), isNull);
      expect(event(date: DateTime(2026, 12, 7, 11)).nextAlarmAt(now), isNull);
      final birthday = event(date: DateTime(2020, 12, 7, 11, 30), yearly: true, remind: 0);
      expect(birthday.nextAlarmAt(now), DateTime(2027, 12, 7, 11, 30));
    });
  });

  test('only alarms within the horizon are set, soonest first, ids stable', () {
    final plan = EventAlarms.plan([
      event(id: 'later', date: DateTime(2026, 12, 20, 9)),
      event(id: 'soon'),
      event(id: 'far', date: DateTime(2027, 6, 1, 9)),
      event(id: 'off', alarm: false),
    ], now);
    expect([for (final p in plan) p.$3.id], ['soon', 'later']);
    expect(plan.first.$1, EventAlarms.idFor('soon'));
    expect(EventAlarms.idFor('soon'), isNot(EventAlarms.idFor('later')));
  });

  test('the alarm says when it starts', () {
    // intl puts a narrow space before PM.
    expect(EventAlarms.describe(event(), DateTime(2026, 12, 7, 18, 30)).replaceAll(' ', ' '), 'Starts at 7:00 PM');
    expect(EventAlarms.describe(event(remind: 0), DateTime(2026, 12, 7, 19)), 'Starting now');
    expect(
      EventAlarms.describe(event(hasTime: false, remind: Countdown.minutesPerDay), DateTime(2026, 12, 6, 9)),
      'Tomorrow',
    );
  });

  test('a reminder picked as a date and time reads naturally', () {
    expect(Countdown.describeRemind(27 * 60), '1 day 3 hours before');
    expect(Countdown.describeRemind(90), '1 hour 30 minutes before');
    expect(Countdown.describeRemind(15), '15 minutes before');
    expect(Countdown.describeRemind(120), '2 hours before');
    expect(Countdown.describeRemind(2 * Countdown.minutesPerDay), '2 days before');
  });

  test('the alarm setting is saved with the event', () {
    final e = Countdown.fromJson('x', event().toJson());
    expect(e.alarm, isTrue);
    expect(Countdown.fromJson('y', const {'title': 'Old'}).alarm, isFalse);
  });
}
