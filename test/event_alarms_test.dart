import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/event_alarms.dart';
import 'package:closer_app/core/services/event_popups.dart';
import 'package:closer_app/core/services/live_sync.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _Backend implements CloserBackend {
  _Backend(this.users, this.lists);

  final Stream<AppUser?> users;
  final Stream<List<Countdown>> lists;

  @override
  Stream<String?> authState() => Stream.value('me');

  @override
  Stream<AppUser?> watchUser(String uid) => users;

  @override
  Stream<List<Countdown>> watchCountdowns(String pairId) => lists;

  @override
  dynamic noSuchMethod(Invocation i) => throw UnimplementedError('${i.memberName}');
}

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

  group('what this phone is given to ring', () {
    test('every event still on with an alarm, however far ahead', () {
      final plan = EventAlarms.plan([
        event(id: 'soon'),
        event(id: 'far', date: DateTime(2027, 6, 1, 9)),
        event(id: 'off', alarm: false),
        event(id: 'done', done: true),
        event(id: 'old', date: DateTime(2026, 12, 2)),
      ], now);
      expect([for (final a in plan) a.moment.split('@').first], ['soon', 'far']);
      expect(plan.first.at, DateTime(2026, 12, 7, 18, 30));
      expect(plan.first.begins, DateTime(2026, 12, 7, 19));
      expect(plan.first.backup, isFalse);
      // The same key as its pop-up: turned off as it begins, both are answered.
      expect(plan.first.moment, EventPopups.plan([event(id: 'soon')], now).single.key);
    });

    test('it can be put off up to the event itself, never past it', () {
      expect(EventAlarms.plan([event()], now).single.until, DateTime(2026, 12, 7, 19));
      final day = event(date: DateTime(2026, 12, 12), hasTime: false, remind: Countdown.minutesPerDay);
      final alarm = EventAlarms.plan([day], now).single;
      expect(alarm.at, DateTime(2026, 12, 11, Countdown.alarmHourAllDay));
      expect(alarm.begins, DateTime(2026, 12, 12, Countdown.alarmHourAllDay));
      expect(alarm.until, DateTime(2026, 12, 12, 23, 59));
      expect(alarm.allDay, isTrue);
    });

    test('after its reminder it stays listed, so putting it off keeps working', () {
      final late = EventAlarms.plan([event()], DateTime(2026, 12, 7, 18, 40)).single;
      // Rings as it begins, unless the reminder did ring.
      expect(late.at, DateTime(2026, 12, 7, 19));
      expect(late.backup, isTrue);
      final begun = EventAlarms.plan([event()], DateTime(2026, 12, 7, 19, 5)).single;
      expect(begun.at, isNull);
      expect(begun.moment, late.moment);
      expect(begun.toMap().containsKey('at'), isFalse);
      expect(EventAlarms.plan([event(remind: 0)], now).single.backup, isFalse);
    });

    test('a yearly one is listed for today and for next year', () {
      final birthday = event(date: DateTime(2020, 12, 7, 11, 30), yearly: true);
      final plan = EventAlarms.plan([birthday], now);
      expect(
        [for (final a in plan) (a.at, a.begins)],
        [(DateTime(2027, 12, 7, 11), DateTime(2027, 12, 7, 11, 30)), (null, DateTime(2026, 12, 7, 11, 30))],
      );
    });
  });

  test('while the app starts, nothing is cleared until the events are known', () async {
    final users = StreamController<AppUser?>();
    final lists = StreamController<List<Countdown>>();
    final backend = _Backend(users.stream, lists.stream);
    final c = ProviderContainer(overrides: [backendProvider.overrideWithValue(backend)]);
    addTearDown(c.dispose);
    final seen = <List<Countdown>?>[];
    c.listen(eventsToRingProvider, (_, next) => seen.add(next), fireImmediately: true);
    AppUser me(String? pairId) => AppUser(uid: 'me', displayName: 'Me', createdAt: now, pairId: pairId);
    Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 20));

    await settle();
    expect(seen, [null]);
    users.add(me('p'));
    await settle();
    expect(seen, [null], reason: 'paired, but its events are still loading');
    lists.add([event()]);
    await settle();
    expect(seen.last?.single.title, 'Dinner');
    // Left the pair: its alarms go.
    users.add(me(null));
    await settle();
    expect(seen.last, isEmpty);
  });

  test('a reminder picked as a date and time reads naturally', () {
    expect(englishL10n.remindText(27 * 60), '1 day 3 hours before');
    expect(englishL10n.remindText(90), '1 hour 30 minutes before');
    expect(englishL10n.remindText(15), '15 minutes before');
    expect(englishL10n.remindText(120), '2 hours before');
    expect(englishL10n.remindText(2 * Countdown.minutesPerDay), '2 days before');
  });

  test('the alarm setting is saved with the event', () {
    final e = Countdown.fromJson('x', event().toJson());
    expect(e.alarm, isTrue);
    expect(Countdown.fromJson('y', const {'title': 'Old'}).alarm, isFalse);
  });
}
