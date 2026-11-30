import 'package:closer_app/core/ui/clock.dart';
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
}
