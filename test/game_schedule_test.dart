import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Thursday, 3 December 2026, 9:40.
  final now = DateTime(2026, 12, 3, 9, 40);

  test('off has no next game', () {
    expect(const GameSchedule(days: {0, 1, 2, 3, 4, 5, 6}).nextRun(now), isNull);
  });

  test('later today', () {
    const s = GameSchedule(enabled: true, days: {4});
    expect(s.nextRun(now), DateTime(2026, 12, 3, 20));
  });

  test('time passed today and not sent yet: soon', () {
    const s = GameSchedule(enabled: true, days: {4}, hour: 9, minute: 30);
    expect(s.nextRun(now), now);
  });

  test('already sent today: next matching day', () {
    const s = GameSchedule(enabled: true, days: {4, 6}, hour: 9, minute: 30, lastRunKey: '2026-12-03');
    expect(s.nextRun(now), DateTime(2026, 12, 5, 9, 30));
  });

  test('only Thursdays and already sent: next week', () {
    const s = GameSchedule(enabled: true, days: {4}, hour: 9, minute: 30, lastRunKey: '2026-12-03');
    expect(s.nextRun(now), DateTime(2026, 12, 10, 9, 30));
  });

  test('cancelled games are not open', () {
    expect(GameStatus.cancelled.isOpen, isFalse);
    expect(GameStatus.guesserTurn.isOpen, isTrue);
  });
}
