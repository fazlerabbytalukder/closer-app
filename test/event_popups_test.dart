import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/event_popups.dart';
import 'package:closer_moments/closer_moments.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 7, 12);
  Countdown event({
    String id = 'e',
    DateTime? date,
    bool hasTime = true,
    bool yearly = false,
    bool done = false,
    bool alarm = false,
    bool virtual = false,
    String place = '',
    EventCategory category = EventCategory.date,
  }) => Countdown(
    id: id,
    title: 'Dinner',
    date: date ?? DateTime(2026, 12, 7, 19),
    createdBy: 'a',
    hasTime: hasTime,
    remindMinutesBefore: 30,
    repeatsYearly: yearly,
    done: done,
    alarm: alarm,
    isVirtual: virtual,
    place: place,
    category: category,
  );
  String plain(String s) => s.replaceAll('\u202f', ' ');

  group('when an event begins', () {
    test('at its own time, whatever its reminder and alarm say', () {
      expect(event().beginsAt(now), DateTime(2026, 12, 7, 19));
      expect(event(alarm: true).beginsAt(now), DateTime(2026, 12, 7, 19));
    });

    test('all-day ones in the morning', () {
      final e = event(date: DateTime(2026, 12, 9), hasTime: false);
      expect(e.beginsAt(now), DateTime(2026, 12, 9, Countdown.alarmHourAllDay));
    });

    test('one that began a while ago only counts when asked for', () {
      final e = event(date: DateTime(2026, 12, 7, 11));
      expect(e.beginsAt(now), isNull);
      expect(e.beginsAt(now, late: EventPopups.late), DateTime(2026, 12, 7, 11));
      // Across midnight too.
      final lastNight = event(date: DateTime(2026, 12, 6, 23));
      expect(lastNight.beginsAt(DateTime(2026, 12, 7, 8), late: EventPopups.late), DateTime(2026, 12, 6, 23));
      expect(event(date: DateTime(2026, 12, 6, 19)).beginsAt(now, late: EventPopups.late), isNull);
    });

    test('a yearly one moves to next year; a done one never opens', () {
      final e = event(date: DateTime(2020, 12, 7, 11), yearly: true);
      expect(e.beginsAt(now), DateTime(2027, 12, 7, 11));
      expect(e.beginsAt(now, late: EventPopups.late), DateTime(2026, 12, 7, 11));
      expect(event(done: true).beginsAt(now), isNull);
    });
  });

  test('every event to come gets a pop-up, with or without an alarm', () {
    final plan = EventPopups.plan([
      event(id: 'a'),
      event(id: 'b', alarm: true),
      // Beyond the 62 days alarms are set for.
      event(id: 'far', date: DateTime(2027, 6, 1, 9)),
      event(id: 'old', date: DateTime(2026, 12, 2)),
      event(id: 'done', done: true),
    ], now);
    expect([for (final p in plan) p.key.split('@').first], ['a', 'b', 'far']);
  });

  test('moved to another time, it is a new pop-up; edited, the same one', () {
    String key(Countdown e) => EventPopups.plan([e], now).single.key;
    expect(key(event(place: 'Luigi’s')), key(event()));
    expect(key(event(date: DateTime(2026, 12, 7, 20))), isNot(key(event())));
    // MomentStore.java reads the moment back from the key.
    expect(key(event()), endsWith('@${DateTime(2026, 12, 7, 19).millisecondsSinceEpoch}'));
  });

  test('it says what, when and where', () {
    final p = EventPopups.plan([event(place: ' Luigi’s ')], now).single;
    expect(p.headline, 'It’s time for your date!');
    expect(plain(p.lateHeadline), 'This began at 7:00 PM');
    expect(plain(p.detail), 'Monday 7 December, 7:00 PM · In person\n📍 Luigi’s');
    final call = EventPopups.plan([event(category: EventCategory.call)], now).single;
    expect(call.headline, 'It’s time for your call!');
    expect(plain(call.detail), 'Monday 7 December, 7:00 PM');
    final day = EventPopups.plan([event(date: DateTime(2026, 12, 9), hasTime: false)], now).single;
    expect(day.headline, 'Your date is today!');
    expect(day.lateHeadline, 'Your date is today!');
    expect(day.detail, 'Wednesday 9 December · In person');
  });

  test('best friends hang out, they have no date', () {
    String headline({bool hasTime = true}) =>
        EventPopups.plan([event(hasTime: hasTime)], now, mode: PairMode.friends).single.headline;
    expect(headline(), 'It’s time to hang out!');
    expect(headline(hasTime: false), 'You’re hanging out today!');
  });

  test('off Android nothing is asked for', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('closer_moments'),
      (_) async => false,
    );
    expect(await MomentPopups.canOpenOnTop(), isTrue);
    expect(await EventPopups.missing(), isNull);
  });
}
