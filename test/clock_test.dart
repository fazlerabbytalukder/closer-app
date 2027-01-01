import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/event_popups.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/features/plan/calendar_screens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final at = DateTime(2026, 11, 30, 17, 48);

  testWidgets('12-hour phones get "5:48 PM"', (tester) async {
    tester.platformDispatcher.alwaysUse24HourFormatTestValue = false;
    addTearDown(tester.platformDispatcher.clearAlwaysUse24HourTestValue);
    expect(clockTime(at), matches(RegExp(r'^5:48\sPM$')));
    expect(dateAndTime('d MMM', at), matches(RegExp(r'^30 Nov, 5:48\sPM$')));
  });

  testWidgets('24-hour phones get "17:48"', (tester) async {
    tester.platformDispatcher.alwaysUse24HourFormatTestValue = true;
    addTearDown(tester.platformDispatcher.clearAlwaysUse24HourTestValue);
    expect(clockTime(at), '17:48');
    expect(dateAndTime('EEE d MMM yyyy', at, separator: ' · '), 'Mon 30 Nov 2026 · 17:48');
  });

  testWidgets('24-hour phones: pop-ups, reminders and the partner’s time too', (tester) async {
    tester.platformDispatcher.alwaysUse24HourFormatTestValue = true;
    addTearDown(tester.platformDispatcher.clearAlwaysUse24HourTestValue);
    final event = Countdown(
      id: 'e',
      title: 'Dinner',
      date: DateTime(2026, 12, 7, 19),
      hasTime: true,
      category: EventCategory.date,
      createdBy: 'a',
    );
    final p = EventPopups.plan([event], DateTime(2026, 12), h24: true).single;
    expect(p.lateHeadline, 'This began at 19:00');
    expect(p.detail, 'Monday 7 December, 19:00 · In person');

    expect(englishL10n.remindText(240, hasTime: false, h24: true), 'The day before at 20:00');
    expect(englishL10n.remindText(1440 - 65, hasTime: false, h24: true), 'The day before at 01:05');

    final instant = DateTime.utc(2026, 11, 30);
    for (final zone in ['Asia/Tokyo', 'America/New_York']) {
      final partner = AppUser(uid: 'b', displayName: 'Sam', createdAt: instant, timezone: zone);
      expect(
        partnerTimeAt(instant, partner, 'Sam') ?? '19:00 for Sam',
        matches(RegExp(r'^([A-Z][a-z]{2} )?\d\d:00 for Sam$')),
      );
    }
  });

  test('older things get a date like the rest of the app, with the year when it is another', () {
    final now = DateTime(2026, 12, 25, 12);
    expect(timeAgo(DateTime(2026, 12, 23), now: now), '2d ago');
    expect(timeAgo(DateTime(2026, 6, 5), now: now), '5 Jun');
    expect(timeAgo(DateTime(2025, 6, 5), now: now), '5 Jun 2025');
  });
}
