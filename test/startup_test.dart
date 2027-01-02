import 'dart:async';

import 'package:closer_app/app/startup_app.dart';
import 'package:closer_app/core/data/backend_factory.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/app_startup.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/features/onboarding/intro_screens.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Backend extends Fake implements CloserBackend {
  _Backend({this.simulated = false, this.onInit});

  final bool simulated;
  final Future<void> Function()? onInit;
  int initCount = 0;

  @override
  bool get isSimulated => simulated;

  @override
  Future<void> init() async {
    initCount++;
    await onInit?.call();
  }
}

Future<void> _nothing() async {}

Widget _ready(StartupData _) => const MaterialApp(home: Scaffold(body: Text('Ready')));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({'offline_queue': 'keep this', 'intro_seen': true});
    prefs = await SharedPreferences.getInstance();
  });
  tearDown(() => AppTheme.useHeadingFontFor('en'));

  StartupInitializer initializer({
    bool bubble = false,
    Future<SharedPreferences> Function()? loadPreferences,
    Future<CloserBackend> Function()? loadBackend,
    Future<void> Function()? initializeNotifications,
  }) => StartupInitializer(
    bubble: bubble,
    loadPreferences: loadPreferences ?? () async => prefs,
    setOrientation: _nothing,
    loadEmoji: (_) async {},
    loadBackend: loadBackend ?? () async => _Backend(),
    initializeNotifications: initializeNotifications ?? _nothing,
    registerCallHandler: _nothing,
  );

  test('startup runs in order and retains its completed result', () async {
    final steps = <String>[];
    final backend = _Backend();
    final startup = StartupInitializer(
      loadPreferences: () async {
        steps.add('preferences');
        return prefs;
      },
      setOrientation: () async => steps.add('orientation'),
      loadEmoji: (_) async => steps.add('emoji'),
      loadBackend: () async {
        steps.add('backend');
        return backend;
      },
      initializeNotifications: () async => steps.add('notifications'),
      registerCallHandler: () async => steps.add('calls'),
    );
    final result = await startup.load();
    expect(identical(await startup.load(), result), isTrue);
    expect(identical(result.backend, backend), isTrue);
    expect(steps, ['preferences', 'orientation', 'emoji', 'backend', 'notifications', 'calls']);
    expect(prefs.getString('offline_queue'), 'keep this');
    expect(prefs.getBool('intro_seen'), isTrue);
  });

  test('a synchronous preferences failure can be retried', () async {
    var attempts = 0;
    final startup = initializer(
      loadPreferences: () {
        if (++attempts == 1) throw StateError('preferences unavailable');
        return Future.syncValue(prefs);
      },
    );
    await expectLater(startup.load(), throwsStateError);
    expect((await startup.load()).preferences, same(prefs));
    expect(attempts, 2);
  });

  test('notification failure retries the failed step without recreating the backend', () async {
    var backendLoads = 0;
    var notificationLoads = 0;
    final backend = _Backend();
    final startup = initializer(
      loadBackend: () async {
        backendLoads++;
        return backend;
      },
      initializeNotifications: () async {
        if (++notificationLoads == 1) throw StateError('notifications unavailable');
      },
    );
    await expectLater(startup.load(), throwsStateError);
    expect((await startup.load()).backend, same(backend));
    expect(backendLoads, 1);
    expect(notificationLoads, 2);
  });

  test('concurrent startup attempts share pending work', () async {
    final backend = Completer<CloserBackend>();
    var loads = 0;
    final startup = initializer(
      loadBackend: () {
        loads++;
        return backend.future;
      },
    );
    final first = startup.load();
    final second = startup.load();
    expect(identical(first, second), isTrue);
    backend.complete(_Backend());
    expect(identical(await first, await second), isTrue);
    expect(loads, 1);
  });

  test('bubble startup skips orientation and full-app native setup', () async {
    final steps = <String>[];
    final startup = StartupInitializer(
      bubble: true,
      loadPreferences: () async => prefs,
      setOrientation: () async => steps.add('orientation'),
      loadEmoji: (_) async => steps.add('emoji'),
      loadBackend: () async => _Backend(),
      initializeNotifications: () async => steps.add('notifications'),
      registerCallHandler: () async => steps.add('calls'),
    );
    await startup.load();
    expect(steps, ['emoji']);
  });

  test('backend retry retains the same instance after partial initialization', () async {
    var attempts = 0;
    var creations = 0;
    var reporting = 0;
    var messaging = 0;
    final backend = _Backend(
      onInit: () async {
        if (++attempts == 1) throw StateError('backend failed');
      },
    );
    final startup = BackendInitializer(
      create: () {
        creations++;
        return backend;
      },
      initializeReporting: () async => reporting++,
      initializeMessaging: () async => messaging++,
    );
    await expectLater(startup.load(), throwsStateError);
    expect(await startup.load(), same(backend));
    expect(await startup.load(), same(backend));
    expect(creations, 1);
    expect(backend.initCount, 2);
    expect(reporting, 1);
    expect(messaging, 1);
  });

  test('a synchronous backend constructor failure can be retried', () async {
    var attempts = 0;
    final startup = BackendInitializer(
      create: () {
        if (++attempts == 1) throw StateError('constructor failed');
        return _Backend();
      },
      initializeReporting: _nothing,
      initializeMessaging: _nothing,
    );
    await expectLater(startup.load(), throwsStateError);
    expect(await startup.load(), isA<_Backend>());
    expect(attempts, 2);
  });

  test('messaging retry does not repeat backend or reporting setup', () async {
    final backend = _Backend();
    var reporting = 0;
    var messaging = 0;
    final startup = BackendInitializer(
      create: () => backend,
      initializeReporting: () async => reporting++,
      initializeMessaging: () async {
        if (++messaging == 1) throw StateError('messaging failed');
      },
    );
    await expectLater(startup.load(), throwsStateError);
    await startup.load();
    expect(backend.initCount, 1);
    expect(reporting, 1);
    expect(messaging, 2);
  });

  test('the local backend does not initialize Firebase reporting or messaging', () async {
    final steps = <String>[];
    await BackendInitializer(
      create: () => _Backend(simulated: true),
      initializeReporting: () async => steps.add('reporting'),
      initializeMessaging: () async => steps.add('messaging'),
    ).load();
    expect(steps, isEmpty);
  });

  testWidgets('splash hands over to the app after successful initialization', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      // Flutter Animate's delayed splash effects finish after disposal.
      await tester.pump(const Duration(seconds: 1));
    });
    final backend = Completer<CloserBackend>();
    await tester.pumpWidget(
      StartupApp(
        initializer: initializer(loadBackend: () => backend.future),
        readyBuilder: _ready,
      ),
    );
    expect(find.byType(SplashScreen), findsOneWidget);
    backend.complete(_Backend());
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
    expect(find.byType(StartupErrorScreen), findsNothing);
  });

  testWidgets('a saved-language error offers Retry and repeated taps start only once', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      // Flutter Animate's delayed splash effects finish after disposal.
      await tester.pump(const Duration(seconds: 1));
    });
    await prefs.setString('app_language', 'bn');
    var attempts = 0;
    final backend = Completer<CloserBackend>();
    await tester.pumpWidget(
      StartupApp(
        initializer: initializer(
          loadBackend: () {
            if (++attempts == 1) throw StateError('private internal details');
            return backend.future;
          },
        ),
        readyBuilder: _ready,
      ),
    );
    await tester.pumpAndSettle();
    final words = lookupAppLocalizations(const Locale('bn'));
    expect(find.text(words.startupErrorBody), findsOneWidget);
    expect(find.textContaining('private internal'), findsNothing);
    await tester.tap(find.text(words.commonTryAgain));
    await tester.tap(find.text(words.commonTryAgain));
    await tester.pump();
    expect(find.byType(SplashScreen), findsOneWidget);
    backend.complete(_Backend());
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
    expect(attempts, 2);
    expect(prefs.getString('app_language'), 'bn');
    expect(prefs.getString('offline_queue'), 'keep this');
  });

  testWidgets('timeout keeps the recovery screen until Retry, even if initialization finishes late', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      // Flutter Animate's delayed splash effects finish after disposal.
      await tester.pump(const Duration(seconds: 1));
    });
    final backend = Completer<CloserBackend>();
    var attempts = 0;
    await tester.pumpWidget(
      StartupApp(
        initializer: initializer(
          loadBackend: () {
            attempts++;
            return backend.future;
          },
        ),
        readyBuilder: _ready,
      ),
    );
    await tester.pump(const Duration(seconds: 31));
    await tester.pumpAndSettle();
    expect(find.text(englishL10n.startupTimeoutBody), findsOneWidget);
    backend.complete(_Backend());
    await tester.pump();
    expect(find.text('Ready'), findsNothing);
    await tester.tap(find.text(englishL10n.commonTryAgain));
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
    expect(attempts, 1);
  });

  testWidgets('Retry after timeout safely joins initialization still in progress', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      // Flutter Animate's delayed splash effects finish after disposal.
      await tester.pump(const Duration(seconds: 1));
    });
    final backend = Completer<CloserBackend>();
    var attempts = 0;
    await tester.pumpWidget(
      StartupApp(
        initializer: initializer(
          loadBackend: () {
            attempts++;
            return backend.future;
          },
        ),
        readyBuilder: _ready,
      ),
    );
    await tester.pump(const Duration(seconds: 31));
    await tester.pumpAndSettle();
    await tester.tap(find.text(englishL10n.commonTryAgain));
    await tester.pump();
    expect(find.byType(SplashScreen), findsOneWidget);
    backend.complete(_Backend());
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
    expect(attempts, 1);
  });

  testWidgets('a late startup error is consumed and can be retried', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      // Flutter Animate's delayed splash effects finish after disposal.
      await tester.pump(const Duration(seconds: 1));
    });
    final backend = Completer<CloserBackend>();
    var attempts = 0;
    await tester.pumpWidget(
      StartupApp(
        initializer: initializer(loadBackend: () => ++attempts == 1 ? backend.future : Future.syncValue(_Backend())),
        readyBuilder: _ready,
      ),
    );
    await tester.pump(const Duration(seconds: 31));
    await tester.pumpAndSettle();
    backend.completeError(StateError('late failure'));
    await tester.pump();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text(englishL10n.commonTryAgain));
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
    expect(attempts, 2);
  });

  testWidgets('disposing startup cancels the deadline and ignores late completion', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      // Flutter Animate's delayed splash effects finish after disposal.
      await tester.pump(const Duration(seconds: 1));
    });
    final backend = Completer<CloserBackend>();
    await tester.pumpWidget(
      StartupApp(
        initializer: initializer(loadBackend: () => backend.future),
        readyBuilder: _ready,
      ),
    );
    await tester.pumpWidget(const SizedBox.shrink());
    backend.complete(_Backend());
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  testWidgets('preferences failure uses the phone language and remains recoverable', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      // Flutter Animate's delayed splash effects finish after disposal.
      await tester.pump(const Duration(seconds: 1));
    });
    tester.platformDispatcher.localesTestValue = const [Locale('bn')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    var attempts = 0;
    await tester.pumpWidget(
      StartupApp(
        initializer: initializer(
          loadPreferences: () {
            if (++attempts == 1) throw StateError('preferences failed');
            return Future.syncValue(prefs);
          },
        ),
        readyBuilder: _ready,
      ),
    );
    await tester.pumpAndSettle();
    final words = lookupAppLocalizations(const Locale('bn'));
    expect(find.text(words.startupTitle), findsOneWidget);
    await tester.tap(find.text(words.commonTryAgain));
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
  });

  testWidgets('recovery respects the saved dark theme and Arabic direction', (tester) async {
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      // Flutter Animate's delayed splash effects finish after disposal.
      await tester.pump(const Duration(seconds: 1));
    });
    await prefs.setString('app_language', 'ar');
    await prefs.setString('theme_mode', 'dark');
    await tester.pumpWidget(
      StartupApp(
        initializer: initializer(loadBackend: () => Future.error(StateError('unavailable'))),
        readyBuilder: _ready,
      ),
    );
    await tester.pumpAndSettle();
    final title = tester.element(find.text(lookupAppLocalizations(const Locale('ar')).startupTitle));
    expect(Directionality.of(title), TextDirection.rtl);
    expect(Theme.of(title).brightness, Brightness.dark);
  });
}
