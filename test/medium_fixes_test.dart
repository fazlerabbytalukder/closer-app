import 'package:closer_app/core/data/firebase/send_queue.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('a trip under way', () {
    final trip = Countdown(
      id: 't',
      title: 'Trip',
      date: DateTime(2026, 12, 5),
      endDate: DateTime(2026, 12, 10),
      createdBy: 'a',
    );

    test('counts 0 days while it lasts, not "in -2 days"', () {
      expect(trip.daysLeft(DateTime(2026, 12, 7, 12)), 0);
      expect(trip.daysLeft(DateTime(2026, 12, 3, 12)), 2);
    });

    test('a finished one-off still counts as past', () {
      final dinner = Countdown(id: 'd', title: 'Dinner', date: DateTime(2026, 12, 5, 20), createdBy: 'a', hasTime: true);
      expect(dinner.daysLeft(DateTime(2026, 12, 7)), lessThan(0));
    });
  });

  test('a to-do ticked off offline shows done before the server stamps it', () {
    const t = Todo(id: '1', listId: 'l', text: 'Milk', createdBy: 'a', doneBy: 'a');
    expect(t.isDone, isTrue);
    const open = Todo(id: '2', listId: 'l', text: 'Eggs', createdBy: 'a');
    expect(open.isDone, isFalse);
  });

  test('only one engine sends the queue at a time', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final app = SendQueue(prefs: prefs);
    final chatHead = SendQueue(prefs: prefs);
    final now = DateTime(2026, 12, 8, 12);
    expect(await app.takeLease(now: now), isTrue);
    expect(await chatHead.takeLease(now: now), isFalse);
    expect(await app.takeLease(now: now), isTrue, reason: 'renewing its own');
    await app.releaseLease();
    expect(await chatHead.takeLease(now: now), isTrue);
    // One that crashed holding it: it runs out.
    expect(await app.takeLease(now: now.add(SendQueue.leaseFor + const Duration(seconds: 1))), isTrue);
  });

  test('a yearly trip over New Year shows on 1 January too', () {
    final trip = Countdown(
      id: 'ny',
      title: 'New Year trip',
      date: DateTime(2024, 12, 30),
      endDate: DateTime(2025, 1, 2),
      createdBy: 'a',
      repeatsYearly: true,
    );
    expect(trip.occursOn(DateTime(2027)), isTrue);
    expect(trip.occursOn(DateTime(2026, 12, 31)), isTrue);
    expect(trip.occursOn(DateTime(2027, 1, 3)), isFalse);
    expect(trip.occursOn(DateTime(2024, 12, 29)), isFalse);
  });
}
