import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/features/memories/memories_screen.dart';
import 'package:closer_app/features/send/reply_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Serves [items] (newest first) and notes how many were asked for.
class _Backend extends Fake implements CloserBackend {
  _Backend(this.items);

  final List<Item> items;
  final asked = <int>[];

  @override
  bool get isSimulated => true;
  @override
  Future<String?> resolveImage(String? ref) async => null;
  @override
  Stream<List<Item>> watchItems(String pairId, {int limit = 200}) {
    asked.add(limit);
    return Stream.value(items.take(limit).toList());
  }

  @override
  Stream<Item?> watchItem(String pairId, String itemId) => Stream.value(items.where((i) => i.id == itemId).firstOrNull);
}

List<Item> _items(int n, {bool Function(int i)? kept}) => [
  for (var i = 0; i < n; i++)
    Item(
      id: 'i$i',
      type: ItemType.photo,
      senderId: 'them',
      saveToMemories: kept?.call(i) ?? true,
      createdAt: DateTime(2026, 12, 20).subtract(Duration(hours: i)),
    ),
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  ProviderContainer container(_Backend backend) {
    final c = ProviderContainer(
      overrides: [backendProvider.overrideWithValue(backend), pairIdProvider.overrideWithValue('p')],
    );
    addTearDown(c.dispose);
    return c;
  }

  test('opening the app loads only the newest few', () async {
    final backend = _Backend(_items(300));
    final c = container(backend)..listen(itemsProvider, (_, _) {});
    await pumpEventQueue();
    expect(c.read(itemsProvider).value, hasLength(ItemsWindow.first));
    expect(backend.asked, [ItemsWindow.first]);
  });

  test('a screen that looks further back gets more, once', () async {
    final backend = _Backend(_items(300));
    final c = container(backend)
      ..listen(itemsProvider, (_, _) {})
      ..listen(deepItemsProvider, (_, _) {});
    await pumpEventQueue();
    expect(c.read(itemsProvider).value, hasLength(ItemsWindow.deep));
    expect(backend.asked, [ItemsWindow.first, ItemsWindow.deep]);
  });

  test('nothing more is asked for when everything is loaded already', () async {
    final backend = _Backend(_items(ItemsWindow.first - 1));
    container(backend)
      ..listen(itemsProvider, (_, _) {})
      ..listen(deepItemsProvider, (_, _) {});
    await pumpEventQueue();
    expect(backend.asked, [ItemsWindow.first]);
  });

  testWidgets('older memories are found when none of the newest were kept', (tester) async {
    // Only the ones past the first window are memories.
    final backend = _Backend(_items(100, kept: (i) => i >= 80));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          pairIdProvider.overrideWithValue('p'),
          authUidProvider.overrideWith((_) => Stream.value('me')),
        ],
        child: MaterialApp(
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          home: const MediaQuery(data: MediaQueryData(disableAnimations: true), child: MemoriesScreen()),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(backend.asked, [ItemsWindow.first, ItemsWindow.first + ItemsWindow.page]);
    expect(find.byType(SliverGrid), findsOneWidget);
  });

  testWidgets('replying to a secret one from before the newest few keeps the secret', (tester) async {
    final sent = DateTime(2026, 12);
    // They sent one in secret; 80 went the other way since.
    final backend = _Backend([
      for (var i = 0; i < 80; i++)
        Item(
          id: 'mine$i',
          type: ItemType.photo,
          senderId: 'me',
          createdAt: DateTime(2026, 12, 20).subtract(Duration(minutes: i)),
        ),
      Item(id: 'theirs', type: ItemType.photo, senderId: 'them', secret: true, createdAt: sent),
    ]);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          pairIdProvider.overrideWithValue('p'),
          authUidProvider.overrideWith((_) => Stream.value('me')),
          partnerProvider.overrideWith((_) => Stream.value(AppUser(uid: 'them', displayName: 'Ivy', createdAt: sent))),
          pairProvider.overrideWith(
            (_) => Stream.value(
              Pair(
                id: 'p',
                memberIds: const ['me', 'them'],
                mode: PairMode.couple,
                pairedAt: sent,
                latestItemByUser: {'them': LatestItem(itemId: 'theirs', type: ItemType.photo, sentAt: sent)},
              ),
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          home: const MediaQuery(data: MediaQueryData(disableAnimations: true), child: ReplyScreen()),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.textContaining('secret admirer'), findsOneWidget);
    expect(find.text('From Ivy'), findsNothing);
  });
}
