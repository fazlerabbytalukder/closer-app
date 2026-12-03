import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Mood log', () {
    test('scores and round-trip', () {
      expect(MoodEntry.scoreFor('Loved'), 5);
      expect(MoodEntry.scoreFor('Sad'), 1);
      expect(MoodEntry.scoreFor('Something new'), 3);
      final back = MoodEntry.fromJson(const MoodEntry(uid: 'a', date: '2026-11-15', emoji: '😊', label: 'Happy').toJson());
      expect(back.score, 4);
    });
  });
}
