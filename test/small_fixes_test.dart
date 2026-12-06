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
      expect(const Streak(lastBothActiveDate: '2026-12-06').countedDays(), isEmpty);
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
    expect(inviteTimeLeft(const Duration(hours: 48)), 'Expires in 48 hours');
    expect(inviteTimeLeft(const Duration(hours: 30, minutes: 10)), 'Expires in 31 hours');
    expect(inviteTimeLeft(const Duration(minutes: 20)), 'Expires in 20 minutes');
    expect(inviteTimeLeft(const Duration(seconds: 30)), 'Expires in a minute');
    expect(inviteTimeLeft(Duration.zero), 'This code has expired');
    expect(inviteTimeLeft(const Duration(minutes: -5)), 'This code has expired');
  });

  test('a voice note is gone once played, deleted, or from before "played"', () {
    final at = DateTime.utc(2026, 12, 7);
    ChatMessage voice({bool played = false, String? path = 'v.m4a', DateTime? when, bool uploading = false}) =>
        ChatMessage(
          id: 'v',
          senderId: 'a',
          createdAt: when ?? at,
          type: MessageType.voice,
          mediaPath: path,
          played: played,
          uploading: uploading,
        );
    expect(voice().consumed, isFalse);
    expect(voice(played: true).consumed, isTrue);
    expect(voice(path: null).consumed, isTrue, reason: 'deleted: nothing left to play');
    expect(voice(path: null, uploading: true).consumed, isFalse, reason: 'still uploading');
    expect(voice(when: DateTime.utc(2026, 12, 5)).consumed, isTrue, reason: 'older apps never marked it played');
  });
}
