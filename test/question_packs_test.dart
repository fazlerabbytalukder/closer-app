import 'dart:convert';
import 'dart:io';

import 'package:closer_app/core/data/content.dart';
import 'package:closer_app/core/data/question_order.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/features/together/question_screens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('question packs', () {
    test('every pack holds a year of questions', () {
      for (final p in questionPacks) {
        expect(p.questions.length, 365, reason: p.id);
      }
    });

    test('bundled copy matches the server packs', () {
      for (final p in questionPacks) {
        final raw = jsonDecode(File('functions/src/content/packs/${p.id}.json').readAsStringSync()) as List;
        final server = [for (final q in raw) ((q as Map)['id'], q['text'], q['theme'])];
        final bundled = [for (final q in p.questions) (q.id, q.text, q.theme)];
        expect(bundled, server, reason: '${p.id}: re-run node tool/gen_question_packs.mjs');
      }
    });

    test('every question has a monthly theme, 12–13 per pack', () {
      for (final p in questionPacks) {
        expect(p.questions.every((q) => q.theme.trim().isNotEmpty), isTrue, reason: p.id);
        final themes = p.questions.map((q) => q.theme).toSet();
        expect(themes.length, inInclusiveRange(12, 13), reason: '${p.id}: $themes');
      }
      expect(questionTheme('ev_063'), 'Food & kitchen');
      expect(questionTheme('nope_001'), isNull);
    });

    test('the pair carries the picked pack (defaults to everyday)', () {
      expect(Pair.fromJson('p', const {}).questionPack, 'everyday');
      expect(Pair.fromJson('p', const {'questionPack': 'deep'}).questionPack, 'deep');
      expect(Pair.fromJson('p', const {'questionPack': 'deep'}).toJson()['questionPack'], 'deep');
    });

    test('progress per pack: day and year from the server cursor, only on the 365-day plan', () {
      final p = Pair.fromJson('p', const {
        'questionCursor': {'everyday': 72, 'deep': 366},
        'questionPlan': 2,
      });
      expect(p.packProgress('everyday'), (day: 72, year: 1));
      expect(p.packProgress('deep'), (day: 1, year: 2));
      expect(p.packProgress('spicy'), isNull);
      final old = Pair.fromJson('p', const {'questionCursor': {'everyday': 40}});
      expect(old.packProgress('everyday'), isNull);
      final back = Pair.fromJson('p', p.toJson());
      expect(back.questionCursor, {'everyday': 72, 'deep': 366});
      expect(back.questionPlan, 2);
    });

    test('pack ids are the ones the server and rules accept', () {
      expect(
        questionPacks.map((p) => p.id),
        ['everyday', 'deep', 'longDistance', 'bestFriends', 'spicy'],
      );
    });
  });

  group('day of the year', () {
    DailyQuestion q(int? n) => DailyQuestion(date: '2026-01-01', questionId: 'ev_001', text: 'Q?', dayNumber: n);

    test('day 1 to 365 is year one, then it starts again in year two', () {
      expect(q(1).planDay(), (day: 1, year: 1));
      expect(q(72).planDay(), (day: 72, year: 1));
      expect(q(365).planDay(), (day: 365, year: 1));
      expect(q(366).planDay(), (day: 1, year: 2));
      expect(q(731).planDay(), (day: 1, year: 3));
    });

    test('the card and Past questions say the day and theme', () {
      DailyQuestion at(int? n) => DailyQuestion(date: 'd', questionId: 'ev_063', text: 'Q?', dayNumber: n);
      expect(questionJourney(at(72)), 'Day 72 of 365 · Food & kitchen');
      expect(questionJourney(at(72), short: true), 'Day 72 · Food & kitchen');
      expect(questionJourney(at(370)), 'Year 2 · Day 5 of 365 · Food & kitchen');
      expect(questionJourney(at(null)), 'Food & kitchen');
      expect(questionJourney(const DailyQuestion(date: 'd', questionId: 'old_1', text: 'Q?')), '');
    });

    test('older questions without a day show none', () {
      expect(q(null).planDay(), isNull);
      expect(q(0).planDay(), isNull);
    });

    test('carried and day survive json and the private answer', () {
      final j = const DailyQuestion(
        date: 'd',
        questionId: 'ev_002',
        text: 'Q?',
        carried: true,
        carryDays: 2,
        dayNumber: 2,
        answeredEarlier: ['a'],
      ).toJson();
      final back = DailyQuestion.fromJson('d', j).withMyAnswer('mine');
      expect((back.carried, back.carryDays, back.dayNumber, back.myAnswer), (true, 2, 2, 'mine'));
      expect(back.answeredEarlier, ['a']);
    });
  });

  group('daily rotation', () {
    test('first year runs in order', () {
      for (var d = 0; d < 365; d++) {
        expect(questionIndex('pair1', 'everyday', d, 365), d);
      }
    });

    test('later years use every question once', () {
      final order = cycleOrder('pair1', 'deep', 2, 365);
      expect(order.toSet().length, 365);
    });

    test('matches the server rotation', () {
      expect(questionIndex('pairA', 'everyday', 365, 365), 18);
      expect(questionIndex('pairA', 'everyday', 366, 365), 346);
      expect(questionIndex('pairA', 'everyday', 800, 365), 181);
      expect(questionIndex('pairXyz', 'spicy', 1200, 365), 266);
    });
  });
}
