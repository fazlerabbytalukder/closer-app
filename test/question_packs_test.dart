import 'dart:convert';
import 'dart:io';

import 'package:closer_app/core/data/content.dart';
import 'package:closer_app/core/data/question_order.dart';
import 'package:closer_app/core/models/models.dart';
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
        final server = [for (final q in raw) ((q as Map)['id'], q['text'])];
        final bundled = [for (final q in p.questions) (q.id, q.text)];
        expect(bundled, server, reason: '${p.id}: re-run node tool/gen_question_packs.mjs');
      }
    });

    test('the pair carries the picked pack (defaults to everyday)', () {
      expect(Pair.fromJson('p', const {}).questionPack, 'everyday');
      expect(Pair.fromJson('p', const {'questionPack': 'deep'}).questionPack, 'deep');
      expect(Pair.fromJson('p', const {'questionPack': 'deep'}).toJson()['questionPack'], 'deep');
    });

    test('pack ids are the ones the server and rules accept', () {
      expect(
        questionPacks.map((p) => p.id),
        ['everyday', 'deep', 'longDistance', 'bestFriends', 'spicy'],
      );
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
