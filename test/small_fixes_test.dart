import 'package:closer_app/core/l10n/l10n.dart';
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

  group('all-day event reminded at a picked time', () {
    // Dec 8, all day; the evening before at 8 PM is 4 hours before its day.
    final e = Countdown(
      id: 'e',
      title: 'Trip',
      date: DateTime(2026, 12, 8),
      createdBy: 'a',
      remindMinutesBefore: 240,
      alarm: true,
    );

    test('is a clock-time reminder, not whole days', () {
      expect(e.remindsAtClock, isTrue);
      expect(Countdown(id: 'w', title: 'x', date: DateTime(2026, 12, 8), createdBy: 'a').remindsAtClock, isFalse);
    });

    test('rings at that time, once', () {
      expect(e.nextReminderAt(DateTime(2026, 12, 7, 10)), DateTime(2026, 12, 7, 20));
      expect(e.nextReminderAt(DateTime(2026, 12, 7, 21)), isNull);
      expect(e.nextAlarmAt(DateTime(2026, 12, 7, 10)), DateTime(2026, 12, 7, 20));
    });

    test('says when', () {
      expect(englishL10n.remindText(240, hasTime: false), 'The day before at 8:00 PM');
      expect(englishL10n.remindText(2 * 1440 + 690, hasTime: false), '3 days before at 12:30 PM');
      expect(englishL10n.remindText(1440, hasTime: false), '1 day before');
    });

    test('keeps its alarm when marked done', () {
      expect(e.copyWith(done: true).alarm, isTrue);
    });
  });

  test('a clock-time reminder several days before keeps its clock time', () {
    // 2 days before at 8:00 PM: Dec 6, 20:00, for an all-day event on Dec 8.
    final e = Countdown(id: 'e', title: 'x', date: DateTime(2026, 12, 8), createdBy: 'a', remindMinutesBefore: 1680);
    expect(englishL10n.remindText(e.remindMinutesBefore, hasTime: false), '2 days before at 8:00 PM');
    expect(e.nextReminderAt(DateTime(2026, 12, 2)), DateTime(2026, 12, 6, 20));
  });
}
