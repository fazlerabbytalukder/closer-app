import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/features/plan/calendar_screens.dart';
import 'package:flutter_test/flutter_test.dart';

AppUser _partner(String timezone) =>
    AppUser.fromJson('p', {'displayName': 'Sam', 'createdAt': 0, 'timezone': timezone});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // Midnight UTC: 9 AM in Tokyo, 7 PM the day before in New York.
  final instant = DateTime.utc(2026, 12, 7);
  final localOffset = instant.toLocal().timeZoneOffset;

  test('their clock, when it shows something else', () {
    if (localOffset != const Duration(hours: 9)) {
      expect(otherWallClock(instant, 'Asia/Tokyo'), DateTime(2026, 12, 7, 9));
    }
    if (localOffset != const Duration(hours: -5)) {
      expect(otherWallClock(instant, 'America/New_York'), DateTime(2026, 12, 6, 19));
    }
  });

  test('nothing when the zone is not known yet', () {
    expect(otherWallClock(instant, 'UTC'), isNull);
    expect(otherWallClock(instant, ''), isNull);
    expect(partnerTimeAt(instant, null, 'Sam'), isNull);
  });

  test('nothing for a zone this phone does not know', () {
    expect(otherWallClock(instant, 'Mars/Base'), isNull);
    expect(partnerTimeAt(instant, _partner('Mars/Base'), 'Sam'), isNull);
  });

  test('nothing when the clocks agree', () {
    if (localOffset == const Duration(hours: 6)) {
      expect(otherWallClock(instant, 'Asia/Dhaka'), isNull);
    } else if (localOffset == Duration.zero) {
      expect(otherWallClock(instant, 'Europe/London'), isNull);
    }
  });

  test('the line says the time, and the day when it differs', () {
    // intl puts a narrow no-break space before AM/PM.
    final tokyo = partnerTimeAt(instant, _partner('Asia/Tokyo'), 'Sam')?.replaceAll('\u202f', ' ');
    final ny = partnerTimeAt(instant, _partner('America/New_York'), 'Sam')?.replaceAll('\u202f', ' ');
    if (localOffset == Duration.zero) {
      expect(tokyo, '9:00 AM for Sam');
      expect(ny, 'Sun 7:00 PM for Sam');
    } else {
      expect(tokyo == null || tokyo.endsWith(' for Sam'), isTrue);
      expect(ny == null || ny.endsWith(' for Sam'), isTrue);
    }
  });
}
