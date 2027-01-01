import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Plant', () {
    test('grows one stage per milestone', () {
      expect(Plant.stageForStreak(0), 0);
      expect(Plant.stageForStreak(1), 1);
      expect(Plant.stageForStreak(6), 2);
      expect(Plant.stageForStreak(7), 3);
      expect(Plant.stageForStreak(365), 8);
      expect(Plant.stageForStreak(1000), 8);
    });
  });

  group('Countdown', () {
    final now = DateTime(2026, 11, 8, 23, 30);

    test('days left ignores time of day', () {
      final c = Countdown(id: 'a', title: 'Paris', date: DateTime(2026, 11, 10), createdBy: 'u');
      expect(c.daysLeft(now), 2);
    });

    test('yearly dates roll forward', () {
      final c = Countdown(id: 'a', title: 'Anniversary', date: DateTime(2020, 3), createdBy: 'u', repeatsYearly: true);
      expect(c.nextOccurrence(now), DateTime(2027, 3));
    });

    test('a 29 February birthday is on the 28th in other years, and the 29th in leap ones', () {
      final c = Countdown(id: 'a', title: 'Birthday', date: DateTime(2024, 2, 29), createdBy: 'u', repeatsYearly: true);
      expect(c.nextOccurrence(DateTime(2027, 2)), DateTime(2027, 2, 28));
      expect(c.nextOccurrence(DateTime(2027, 3)), DateTime(2028, 2, 29));
      expect(c.occursOn(DateTime(2027, 2, 28)), isTrue);
      expect(c.occursOn(DateTime(2027, 3)), isFalse);
    });

    test('a reminder days before keeps its clock time across a daylight-saving change', () {
      final c = Countdown(
        id: 'a',
        title: 'Dinner',
        date: DateTime(2026, 3, 29, 19),
        createdBy: 'u',
        hasTime: true,
        remindMinutesBefore: Countdown.minutesPerDay,
      );
      final at = c.nextReminderAt(DateTime(2026, 3));
      expect(at?.hour, 19);
      expect(at?.day, 28);
    });

    test('one-off past dates stay in the past', () {
      final c = Countdown(id: 'a', title: 'Old', date: DateTime(2026), createdBy: 'u');
      expect(c.daysLeft(now), isNegative);
    });

    test('old docs map remindDaysBefore to minutes', () {
      final c = Countdown.fromJson('a', const {'title': 'Old', 'date': 0, 'remindDaysBefore': 3});
      expect(c.remindMinutesBefore, 3 * 24 * 60);
      expect(c.hasTime, isFalse);
    });

    test('next reminder is the lead time, then the moment', () {
      final c = Countdown(
        id: 'a',
        title: 'Dinner',
        date: DateTime(2026, 11, 9, 19, 30),
        createdBy: 'u',
        hasTime: true,
        remindMinutesBefore: 15,
      );
      expect(c.nextReminderAt(now), DateTime(2026, 11, 9, 19, 15));
      expect(c.nextReminderAt(DateTime(2026, 11, 9, 19, 20)), DateTime(2026, 11, 9, 19, 30));
      expect(c.nextReminderAt(DateTime(2026, 11, 9, 19, 31)), isNull);
    });

    test('yearly reminders roll to next year once passed', () {
      final c = Countdown(
        id: 'a',
        title: 'Anniv',
        date: DateTime(2020, 11, 8, 20),
        createdBy: 'u',
        hasTime: true,
        repeatsYearly: true,
        remindMinutesBefore: 60,
      );
      expect(c.nextReminderAt(now), DateTime(2027, 11, 8, 19));
    });

    test('describes reminder lead times', () {
      expect(englishL10n.remindText(0), 'At the time');
      expect(englishL10n.remindText(15), '15 minutes before');
      expect(englishL10n.remindText(60), '1 hour before');
      expect(englishL10n.remindText(2880), '2 days before');
      expect(englishL10n.remindText(10080), '1 week before');
    });
  });

  group('Game', () {
    test('score counts matching guesses', () {
      final g = Game(
        id: 'g',
        subjectUid: 'a',
        guesserUid: 'b',
        questions: const [],
        createdAt: DateTime(2026),
        subjectAnswers: const [0, 1, 2, 3, 0],
        guesses: const [0, 1, 0, 3, 1],
        status: GameStatus.done,
      );
      expect(g.score, 3);
    });

    test('json round trip keeps answers and status', () {
      final g = Game(
        id: 'g',
        subjectUid: 'a',
        guesserUid: 'b',
        questions: const [
          GameQuestion(text: 'Q', options: ['x', 'y']),
        ],
        createdAt: DateTime(2026, 5),
        subjectAnswers: const [1],
        status: GameStatus.guesserTurn,
      );
      final back = Game.fromJson('g', g.toJson());
      expect(back.subjectAnswers, [1]);
      expect(back.status, GameStatus.guesserTurn);
      expect(back.questions.single.options, ['x', 'y']);
    });
  });

  group('Pair', () {
    test('json round trip and partnerOf', () {
      final p = Pair(
        id: 'p',
        memberIds: const ['a', 'b'],
        mode: PairMode.friends,
        pairedAt: DateTime(2026, 1, 2),
        latestItemByUser: {
          'b': LatestItem(itemId: 'i', type: ItemType.note, sentAt: DateTime(2026, 1, 3), caption: 'hi'),
        },
        streak: const Streak(count: 4, best: 9, activeToday: ['a']),
        plant: const Plant(stage: 2, health: PlantHealth.wilted),
        widgetTheme: const {'a': 'mint'},
      );
      final back = Pair.fromJson('p', p.toJson());
      expect(back.partnerOf('a'), 'b');
      expect(back.mode, PairMode.friends);
      expect(back.latestItemByUser['b']!.caption, 'hi');
      expect(back.latestItemByUser['b']!.type, ItemType.note);
      expect(back.streak.best, 9);
      expect(back.plant.health, PlantHealth.wilted);
      expect(back.widgetTheme['a'], 'mint');
    });
  });

  group('NotificationPrefs', () {
    test('copyWith can clear quiet hours', () {
      const p = NotificationPrefs(quietStart: 22, quietEnd: 8);
      final cleared = p.copyWith(quietStart: () => null, quietEnd: () => null);
      expect(cleared.quietStart, isNull);
      expect(NotificationPrefs.fromJson(p.toJson()).quietEnd, 8);
    });
  });
}
