import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/app/router.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _SlowBackend extends Fake implements CloserBackend {
  final auth = StreamController<String?>();
  final me = StreamController<AppUser?>();

  @override
  bool get isSimulated => true;
  @override
  Stream<String?> authState() => auth.stream;
  @override
  Stream<AppUser?> watchUser(String uid) => me.stream;
}

class _GateOpen extends SplashGate {
  @override
  bool build() => true;
}

void main() {
  Future<(_SlowBackend, List<String>)> launch(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final backend = _SlowBackend();
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        backendProvider.overrideWithValue(backend),
        prefsProvider.overrideWithValue(prefs),
        splashGateProvider.overrideWith(_GateOpen.new),
      ],
    );
    addTearDown(container.dispose);
    // Listened to, as the app does: only read, its own listeners are paused.
    final router = container.listen(routerProvider, (_, _) {}).read();
    final seen = <String>[];
    router.routerDelegate.addListener(() => seen.add(router.routerDelegate.currentConfiguration.uri.path));
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(theme: AppTheme.build(Brightness.light, PairMode.couple), routerConfig: router),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    return (backend, seen);
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 20));
  }

  testWidgets('signed in, profile still loading: stays on the splash', (tester) async {
    final (backend, seen) = await launch(tester);
    backend.auth.add('me');
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(seen.toSet(), {'/splash'});
    await close(tester);
  });

  testWidgets('a notification for a dock page switches to it, any other opens on top', (tester) async {
    final root = GlobalKey<NavigatorState>();
    GoRoute page(String path, {GlobalKey<NavigatorState>? on}) => GoRoute(
      path: path,
      parentNavigatorKey: on,
      builder: (_, _) => Scaffold(body: Text('at $path')),
    );
    final router = GoRouter(
      navigatorKey: root,
      initialLocation: '/home',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => shell,
          branches: [
            for (final p in ['/home', '/together', '/compose', '/memories', '/me'])
              StatefulShellBranch(routes: [page(p)]),
          ],
        ),
        page('/plant', on: root),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    for (final (to, canPop) in [
      ('/plant', true),
      ('/home', false),
      ('/home', false),
      ('/memories', false),
      ('/plant', true),
      ('/together', false),
    ]) {
      openRoute(router, to);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: to);
      expect(find.text('at $to'), findsOneWidget, reason: to);
      expect(router.canPop(), canPop, reason: to);
    }
  });

  testWidgets('signed out: leaves the splash', (tester) async {
    final (backend, seen) = await launch(tester);
    backend.auth.add(null);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(seen.last, '/intro');
    await close(tester);
  });
}
