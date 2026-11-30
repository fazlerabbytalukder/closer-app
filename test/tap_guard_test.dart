import 'dart:async';

import 'package:closer_app/core/ui/tap_guard.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class _CountingObserver extends NavigatorObserver {
  int pushes = 0;
  int pops = 0;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) => pushes++;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => pops++;
}

Future<_CountingObserver> _pumpApp(WidgetTester tester) async {
  final counter = _CountingObserver();
  final pushGuard = DuplicatePushGuard();
  addTearDown(pushGuard.dispose);
  final router = GoRouter(
    onEnter: pushGuard.call,
    observers: [TapGuardObserver(), counter],
    routes: [
      GoRoute(
        path: '/',
        builder: (context, _) => Scaffold(
          body: Column(
            children: [
              TextButton(onPressed: () => context.push('/a'), child: const Text('open a')),
              TextButton(onPressed: () => context.push('/b'), child: const Text('open b')),
              TextButton(
                // Like a button that saves something before opening the page.
                onPressed: () async {
                  await Future<void>.delayed(const Duration(milliseconds: 150));
                  if (context.mounted) await context.push('/a');
                },
                child: const Text('save then open a'),
              ),
              TextButton(
                onPressed: () => showDialog<void>(context: context, builder: (_) => const Text('dialog')),
                child: const Text('open dialog'),
              ),
            ],
          ),
        ),
      ),
      for (final p in ['a', 'b'])
        GoRoute(
          path: '/$p',
          builder: (context, _) => Scaffold(
            body: TextButton(onPressed: () => context.pop(), child: Text('back from $p')),
          ),
        ),
    ],
  );
  addTearDown(TapGuardBlock.watchRouteChanges(router.routeInformationProvider));
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      builder: (context, child) => TapGuard(child: child!),
    ),
  );
  // The first page is built a frame later (onEnter is async); then let the
  // guard started by its push run out.
  await tester.pumpAndSettle();
  await tester.pump(const Duration(seconds: 1));
  counter.pushes = 0;
  return counter;
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pumpAndSettle();
  // Let the guard's timer run out.
  await tester.pump(TapGuardBlock.maxDuration);
}

void main() {
  tearDown(TapGuardBlock.reset);

  testWidgets('a fast double tap opens the page once', (tester) async {
    final counter = await _pumpApp(tester);
    final spot = tester.getCenter(find.text('open a'));
    await tester.tapAt(spot);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tapAt(spot);
    await _settle(tester);
    expect(counter.pushes, 1);
    expect(find.text('back from a'), findsOneWidget);
  });

  testWidgets('taps within the same frame open the page once', (tester) async {
    final counter = await _pumpApp(tester);
    final spot = tester.getCenter(find.text('open a'));
    final b = tester.getCenter(find.text('open b'));
    await tester.tapAt(spot);
    await tester.tapAt(spot);
    await tester.tapAt(b);
    await _settle(tester);
    expect(counter.pushes, 1);
    expect(find.text('back from b'), findsNothing);
  });

  testWidgets('a button that waits before opening opens the page once', (tester) async {
    final counter = await _pumpApp(tester);
    final spot = tester.getCenter(find.text('save then open a'));
    for (var i = 0; i < 3; i++) {
      await tester.tapAt(spot);
      await tester.pump(const Duration(milliseconds: 40));
    }
    await _settle(tester);
    expect(counter.pushes, 1);
    // One back press returns to the start: there is no second copy.
    await tester.tap(find.text('back from a'));
    await _settle(tester);
    expect(find.text('save then open a'), findsOneWidget);
  });

  testWidgets('the same page is not pushed on top of itself', (tester) async {
    final counter = await _pumpApp(tester);
    await tester.tap(find.text('open a'));
    await _settle(tester);
    final router = GoRouter.of(tester.element(find.text('back from a')));
    await tester.pump(DuplicatePushGuard.window);
    unawaited(router.push<void>('/a'));
    await _settle(tester);
    expect(counter.pushes, 1);
  });

  testWidgets('tapping a second button right away is ignored', (tester) async {
    final counter = await _pumpApp(tester);
    final b = tester.getCenter(find.text('open b'));
    await tester.tap(find.text('open a'));
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tapAt(b);
    await _settle(tester);
    expect(counter.pushes, 1);
    expect(find.text('back from b'), findsNothing);
  });

  testWidgets('a fast double tap opens the dialog once', (tester) async {
    final counter = await _pumpApp(tester);
    final spot = tester.getCenter(find.text('open dialog'));
    await tester.tapAt(spot);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tapAt(spot);
    await _settle(tester);
    expect(counter.pushes, 1);
    expect(find.text('dialog'), findsOneWidget);
  });

  testWidgets('a fast double tap on back closes only one page', (tester) async {
    final counter = await _pumpApp(tester);
    await tester.tap(find.text('open a'));
    await _settle(tester);
    final spot = tester.getCenter(find.text('back from a'));
    await tester.tapAt(spot);
    await tester.pump(const Duration(milliseconds: 60));
    await tester.tapAt(spot);
    await _settle(tester);
    expect(counter.pops, 1);
    expect(find.text('open a'), findsOneWidget);
  });

  testWidgets('taps work again once the page has opened', (tester) async {
    final counter = await _pumpApp(tester);
    await tester.tap(find.text('open a'));
    await _settle(tester);
    await tester.tap(find.text('back from a'));
    await _settle(tester);
    await tester.tap(find.text('open b'));
    await _settle(tester);
    expect(counter.pushes, 2);
    expect(find.text('back from b'), findsOneWidget);
  });
}
