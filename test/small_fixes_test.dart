import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/features/onboarding/pairing_screens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('streak strip days', () {
    test('the days counted back from the last day you both showed up', () {
      const s = Streak(count: 3, lastBothActiveDate: '2026-12-06');
      expect(s.countedDays(), {'2026-12-06', '2026-12-05', '2026-12-04'});
    });

    test('a day a freeze covered is skipped, so the streak reaches back past it', () {
      const s = Streak(count: 3, lastBothActiveDate: '2026-12-06', lastFrozeDate: '2026-12-05');
      expect(s.countedDays(), {'2026-12-06', '2026-12-04', '2026-12-03'});
    });

    test('across a daylight-saving change, still one per calendar day', () {
      const s = Streak(count: 3, lastBothActiveDate: '2026-03-30');
      expect(s.countedDays(), {'2026-03-30', '2026-03-29', '2026-03-28'});
    });

    test('no streak: nothing', () {
      expect(const Streak(count: 0, lastBothActiveDate: '2026-12-06').countedDays(), isEmpty);
    });
  });

  test('a partner mood older than a day is no longer shown', () {
    final now = DateTime(2026, 12, 6, 12);
    final fresh = Mood(emoji: '😊', label: 'Happy', updatedAt: now.subtract(const Duration(hours: 5)));
    final old = Mood(emoji: '😢', label: 'Sad', updatedAt: now.subtract(const Duration(days: 3)));
    expect(Mood.current(fresh, now), fresh);
    expect(Mood.current(old, now), isNull);
    expect(Mood.current(null, now), isNull);
  });

  test('an invite code says how long it really has left', () {
    expect(inviteTimeLeft(const Duration(hours: 48)), '48 hours');
    expect(inviteTimeLeft(const Duration(hours: 30, minutes: 10)), '31 hours');
    expect(inviteTimeLeft(const Duration(minutes: 20)), '20 minutes');
    expect(inviteTimeLeft(Duration.zero), 'a minute');
  });
}
