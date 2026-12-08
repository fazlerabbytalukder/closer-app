import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 7, 9);

  ProviderContainer container(SendsToday today) => ProviderContainer(
    overrides: [
      isPlusProvider.overrideWithValue(false),
      sendsTodayProvider.overrideWithValue(AsyncData(today)),
      clockProvider.overrideWithValue(AsyncData(now)),
    ],
  );

  test('sends used today count against the free ones', () {
    final c = container((used: 2, resetsAt: DateTime(2026, 12, 8), bonusUsed: false));
    addTearDown(c.dispose);
    expect(c.read(sendsLeftProvider), FreeLimits.sendsPerDay - 2);
  });

  test('past midnight yesterday’s count is gone, with the app still open', () {
    final c = container((used: FreeLimits.sendsPerDay, resetsAt: DateTime(2026, 12, 7), bonusUsed: false));
    addTearDown(c.dispose);
    expect(c.read(sendsLeftProvider), FreeLimits.sendsPerDay);
  });

  test('bonus sends from an ad are taken off what was used', () {
    // 5 sent, 3 of them bonus: the server reports 2 used.
    final c = container((used: FreeLimits.sendsPerDay - 1, resetsAt: DateTime(2026, 12, 8), bonusUsed: false));
    addTearDown(c.dispose);
    expect(c.read(sendsLeftProvider), 1);
  });

  test('the chat loads more messages when asked, and back to the first page when it closes', () {
    final c = ProviderContainer(overrides: [pairIdProvider.overrideWithValue('p')]);
    addTearDown(c.dispose);
    expect(c.read(messagesWindowProvider), MessagesWindow.first);
    c.read(messagesWindowProvider.notifier).grow();
    expect(c.read(messagesWindowProvider), MessagesWindow.first + MessagesWindow.page);
    c.read(messagesWindowProvider.notifier).reset();
    expect(c.read(messagesWindowProvider), MessagesWindow.first);
  });
}
