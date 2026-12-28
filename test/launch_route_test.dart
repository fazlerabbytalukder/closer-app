import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/app/router.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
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
