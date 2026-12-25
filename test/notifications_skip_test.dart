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
  Future<(String, Set<String>)> finishTutorial(WidgetTester tester, {required bool allowed}) async {
    notificationsAllowed = () async => allowed;
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final router = GoRouter(
      initialLocation: '/widget-tutorial',
      routes: [
        GoRoute(path: '/widget-tutorial', builder: (_, _) => const WidgetTutorialScreen()),
        GoRoute(path: '/notifications-permission', builder: (_, _) => const Text('ask')),
        GoRoute(path: '/home', builder: (_, _) => const Text('home')),
      ],
    );
    final container = ProviderContainer(overrides: [prefsProvider.overrideWithValue(prefs)]);
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(theme: AppTheme.build(Brightness.light, PairMode.couple), routerConfig: router),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.scrollUntilVisible(find.text('Done'), 300, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Done'));
    await tester.pump(const Duration(milliseconds: 300));
    // Long enough for the mascots' delayed entrances to run out too.
    await tester.pump(const Duration(seconds: 2));
    return (router.state.matchedLocation, container.read(onboardingFlagsProvider));
  }

  testWidgets('notifications already allowed: straight home, never asked again', (tester) async {
    final (loc, flags) = await finishTutorial(tester, allowed: true);
    expect(loc, '/home');
    expect(flags, containsAll([OnboardingFlags.widgetTutorial, OnboardingFlags.notifications]));
  });

  testWidgets('not allowed yet: the notifications screen asks', (tester) async {
    final (loc, flags) = await finishTutorial(tester, allowed: false);
    expect(loc, '/notifications-permission');
    expect(flags.contains(OnboardingFlags.notifications), isFalse);
  });
}
