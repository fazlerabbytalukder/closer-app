import 'dart:async';

import 'package:closer_app/features/onboarding/intro_screens.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Matrix4 hey(WidgetTester tester) =>
      tester.widget<Transform>(find.byKey(const ValueKey('splash-hey'))).transform.clone();

  Widget splash({Key? key, bool still = false}) => MaterialApp(
    key: key,
    home: Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still),
        child: const SplashScreen(),
      ),
    ),
  );

  Future<void> run(WidgetTester tester, double seconds) async {
    for (var i = 0; i < seconds * 60; i++) {
      await tester.pump(const Duration(microseconds: 16667));
    }
  }

  setUp(() => SplashMascots.clock.value = 0);

  testWidgets('"Hey~" pops out, then sways only a little', (tester) async {
    await tester.pumpWidget(splash());
    expect(hey(tester).entry(0, 0), 0);
    await run(tester, 1);
    expect(hey(tester).entry(0, 0), closeTo(1, 0.01));
    var most = 0.0;
    for (var i = 0; i < 30; i++) {
      await run(tester, 0.2);
      final tilt = hey(tester).entry(1, 0).abs();
      if (tilt > most) most = tilt;
    }
    expect(most, greaterThan(0.03));
    expect(most, lessThan(0.05));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the router’s splash carries on from the first one', (tester) async {
    await tester.pumpWidget(splash(key: const ValueKey('boot')));
    await run(tester, 1.7);
    final before = hey(tester);
    await tester.pumpWidget(splash(key: const ValueKey('app')));
    expect(hey(tester), before);
    // The sparkles start after a moment of their own.
    await run(tester, 1);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a long pause while starting doesn’t skip the entrance', (tester) async {
    await tester.pumpWidget(splash());
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    expect(SplashMascots.clock.value, lessThanOrEqualTo(0.05));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the splash stays up until the router has its first page', (tester) async {
    final ready = Completer<String?>();
    final router = GoRouter(
      redirect: (_, _) => ready.future,
      routes: [GoRoute(path: '/', builder: (_, _) => const Text('Home'))],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        builder: (_, child) => SplashUntilRouted(router: router, child: child!),
      ),
    );
    await run(tester, 1);
    expect(find.byType(SplashScreen), findsOneWidget);
    ready.complete(null);
    await run(tester, 0.2);
    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('with animations off, all is in place and still', (tester) async {
    await tester.pumpWidget(splash(still: true));
    await run(tester, 1);
    expect(hey(tester), Matrix4.identity());
    expect(SplashMascots.clock.value, 0);
    await tester.pumpWidget(const SizedBox());
  });
}
