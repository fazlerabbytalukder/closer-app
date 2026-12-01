import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/features/memories/memories_screen.dart';
import 'package:closer_app/features/plan/todo_screen.dart';
import 'package:closer_app/features/plan/wishlist_screens.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// A stream that never delivers: the data is still loading.
Stream<T> _loading<T>() => StreamController<T>().stream;

Future<void> _pump(WidgetTester tester, Widget screen, List<Override> overrides) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(theme: AppTheme.build(Brightness.light, PairMode.couple), home: screen),
    ),
  );
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  testWidgets('wishlist shows a skeleton, not "empty", while loading', (tester) async {
    await _pump(tester, const WishlistScreen(), [wishesProvider.overrideWith((_) => _loading<List<Wish>>())]);
    expect(find.byType(SkeletonList), findsOneWidget);
    expect(find.text('Wishlist'), findsOneWidget);
    expect(find.text('Dream up things to do'), findsNothing);
  });

  testWidgets('to-dos show a skeleton while loading', (tester) async {
    await _pump(tester, const TodoScreen(), [
      todoListsProvider.overrideWith((_) => _loading<List<TodoList>>()),
      todosProvider.overrideWith((_) => _loading<List<Todo>>()),
    ]);
    expect(find.byType(SkeletonList), findsOneWidget);
  });

  testWidgets('memories show a photo-grid skeleton while loading', (tester) async {
    await _pump(tester, const MemoriesScreen(), [itemsProvider.overrideWith((_) => _loading<List<Item>>())]);
    expect(find.byType(SkeletonGrid), findsOneWidget);
  });

  testWidgets('the wishlist shows its content once the data arrives', (tester) async {
    await _pump(tester, const WishlistScreen(), [wishesProvider.overrideWith((_) => Stream.value(const <Wish>[]))]);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(SkeletonList), findsNothing);
  });
}
