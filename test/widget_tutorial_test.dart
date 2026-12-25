import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/features/onboarding/widget_tutorial_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late GoRouter router;

  Future<void> open(
    WidgetTester tester, {
    bool canPin = true,
    int widgets = 0,
    String name = 'Sam',
    Size size = const Size(411, 914),
    double text = 1,
  }) async {
    canPinWidget = () async => canPin;
    installedWidgets = () async => widgets;
    notificationsAllowed = () async => true;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    router = GoRouter(
      initialLocation: '/widget-tutorial',
      routes: [
        GoRoute(path: '/widget-tutorial', builder: (_, _) => const WidgetTutorialScreen()),
        GoRoute(path: '/home', builder: (_, _) => const Text('home')),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [prefsProvider.overrideWithValue(prefs), partnerNameProvider.overrideWithValue(name)],
        child: MaterialApp.router(
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          routerConfig: router,
          // Animations off, or the phone's story would never settle.
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true, textScaler: TextScaler.linear(text)),
            child: child!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the launcher can add it: one button for that, or later', (tester) async {
    await open(tester);
    expect(find.text('Put Sam on your home screen'), findsOneWidget);
    expect(find.text('Add to home screen').hitTestable(), findsOneWidget);
    expect(find.text('Or place it yourself'), findsOneWidget);
    expect(find.text('Done'), findsNothing);
    await tester.tap(find.text('I’ll do it later'));
    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, '/home');
  });

  testWidgets('the launcher can’t: the steps say how', (tester) async {
    await open(tester, canPin: false);
    expect(find.text('How to add it'), findsOneWidget);
    expect(find.text('Add to home screen'), findsNothing);
    expect(find.text('Done').hitTestable(), findsOneWidget);
  });

  testWidgets('back from the launcher with the widget added: it says so and goes on', (tester) async {
    await open(tester);
    installedWidgets = () async => 1;
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('All set! Sam is on your home screen'), findsOneWidget);
    expect(find.text('Add to home screen'), findsNothing);
    expect(find.text('I’ll do it later').hitTestable(), findsNothing);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, '/home');
  });

  testWidgets('back without it: still offers to add it', (tester) async {
    await open(tester);
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('Add to home screen').hitTestable(), findsOneWidget);
  });

  for (final (size, text) in [
    (const Size(320, 568), 1.0),
    (const Size(320, 640), 2.0),
    (const Size(411, 914), 1.3),
    (const Size(914, 411), 1.0),
    (const Size(1000, 1300), 1.0),
  ]) {
    testWidgets('fits ${size.width.round()}×${size.height.round()} with text ×$text', (tester) async {
      await open(tester, size: size, text: text, name: 'Alexandria-Marie');
      expect(tester.takeException(), isNull);
      // The button is there without scrolling, the last step after it.
      expect(find.text('Add to home screen').hitTestable(), findsOneWidget);
      await tester.scrollUntilVisible(find.text('the photo widget in place'), 200);
      await tester.pumpAndSettle();
      expect(find.text('the photo widget in place').hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
