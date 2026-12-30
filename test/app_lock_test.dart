import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/app_lock.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/lock/app_lock_gate.dart';
import 'package:closer_app/features/lock/app_lock_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Settings → App lock: the PIN, when it asks, and what stays hidden.
void main() {
  const channel = MethodChannel('app.closer/app_lock');
  late DateTime now;
  late bool enrolled;
  late bool recognised;
  late List<String> asked;

  setUp(() {
    now = DateTime(2026, 12, 30, 12);
    enrolled = false;
    recognised = false;
    asked = [];
    AppLock.clock = () => now;
    addTearDown(() => AppLock.clock = DateTime.now);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      asked.add(call.method);
      return switch (call.method) {
        'canUseBiometrics' => enrolled,
        'authenticate' => recognised,
        _ => null,
      };
    });
  });

  Future<ProviderContainer> start(
    WidgetTester tester, {
    String? pin,
    bool biometrics = false,
    String? uid = 'me',
    Widget home = const Scaffold(body: Text('secret')),
    Size size = const Size(411, 914),
    double text = 1,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    if (pin != null) {
      final before = ProviderContainer(overrides: [prefsProvider.overrideWithValue(prefs)]);
      await before.read(appLockProvider.notifier).setPin(pin);
      await before.read(appLockProvider.notifier).setBiometrics(on: biometrics);
      before.dispose();
    }
    final container = ProviderContainer(
      overrides: [prefsProvider.overrideWithValue(prefs), authUidProvider.overrideWithValue(AsyncData(uid))],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: AppLockWatch(
          child: MaterialApp(
            theme: AppTheme.build(Brightness.light, PairMode.couple),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(text)),
              child: AppLockGate(child: child!),
            ),
            home: home,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  Future<void> type(WidgetTester tester, String pin) async {
    for (final d in pin.split('')) {
      await tester.tap(find.text(d));
      await tester.pump();
    }
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
  }

  void go(WidgetTester tester, List<AppLifecycleState> states) =>
      states.forEach(tester.binding.handleAppLifecycleStateChanged);

  Future<void> away(WidgetTester tester, Duration d) async {
    go(tester, [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused]);
    now = now.add(d);
    go(tester, [AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]);
    await tester.pumpAndSettle();
  }

  final locked = find.text('Duosy is locked');

  testWidgets('no PIN, no lock', (tester) async {
    await start(tester);
    await away(tester, const Duration(hours: 5));
    expect(locked, findsNothing);
  });

  testWidgets('starts locked, a wrong PIN stays out, the right one opens', (tester) async {
    await start(tester, pin: '2580');
    expect(locked, findsOneWidget);
    await type(tester, '1111');
    expect(find.text('That’s not your PIN'), findsOneWidget);
    await type(tester, '2580');
    expect(locked, findsNothing);
    expect(find.text('secret'), findsOneWidget);
  });

  testWidgets('nobody signed in: nothing to lock', (tester) async {
    await start(tester, pin: '2580', uid: null);
    expect(locked, findsNothing);
  });

  testWidgets('asks again only after a minute away, or at once when set so', (tester) async {
    final container = await start(tester, pin: '2580');
    await type(tester, '2580');
    await away(tester, const Duration(seconds: 40));
    expect(locked, findsNothing);
    // Something on top of the app isn't leaving it.
    go(tester, [AppLifecycleState.inactive]);
    now = now.add(const Duration(minutes: 10));
    go(tester, [AppLifecycleState.resumed]);
    await tester.pumpAndSettle();
    expect(locked, findsNothing);
    await away(tester, const Duration(seconds: 61));
    expect(locked, findsOneWidget);
    await type(tester, '2580');
    await container.read(appLockProvider.notifier).setAfter(Duration.zero);
    await away(tester, const Duration(seconds: 1));
    expect(locked, findsOneWidget);
  });

  testWidgets('five wrong ones: a pause, longer the next time, kept over a restart', (tester) async {
    final container = await start(tester, pin: '2580');
    final lock = container.read(appLockProvider.notifier);
    for (var i = 0; i < 5; i++) {
      await type(tester, '1111');
    }
    expect(find.textContaining('Too many tries'), findsOneWidget);
    // Even the right one, until then.
    await type(tester, '2580');
    expect(locked, findsOneWidget);
    container.invalidate(appLockProvider);
    await tester.pumpAndSettle();
    expect(container.read(appLockProvider.notifier).wait.inSeconds, 30);
    now = now.add(const Duration(seconds: 31));
    for (var i = 0; i < 5; i++) {
      expect(await lock.check('0000'), isFalse);
    }
    expect(lock.wait.inSeconds, 60);
    now = now.add(const Duration(seconds: 61));
    await type(tester, '2580');
    expect(locked, findsNothing);
    expect(lock.wait, Duration.zero);
  });

  testWidgets('a fingerprint opens it; turned down, it is asked once and the PIN works', (tester) async {
    recognised = true;
    await start(tester, pin: '2580', biometrics: true);
    expect(locked, findsNothing);
    recognised = false;
    await away(tester, const Duration(minutes: 2));
    expect(locked, findsOneWidget);
    asked.clear();
    // Its prompt closing gives the app back the focus: not a new reason to ask.
    go(tester, [AppLifecycleState.inactive, AppLifecycleState.resumed]);
    await tester.pumpAndSettle();
    expect(asked, isNot(contains('authenticate')));
    await type(tester, '2580');
    expect(locked, findsNothing);
  });

  testWidgets('back does not reach the page underneath', (tester) async {
    await start(tester, pin: '2580');
    final nav = tester.state<NavigatorState>(find.byType(Navigator, skipOffstage: false).first);
    nav.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('deeper')))).ignore();
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await type(tester, '2580');
    expect(find.text('deeper'), findsOneWidget);
  });

  testWidgets('what is underneath is not read out and loses the keyboard', (tester) async {
    final field = FocusNode();
    addTearDown(field.dispose);
    await start(
      tester,
      pin: '2580',
      home: Scaffold(
        body: TextField(
          focusNode: field,
          controller: TextEditingController(text: 'half typed'),
        ),
      ),
    );
    await type(tester, '2580');
    field.requestFocus();
    await tester.pumpAndSettle();
    expect(field.hasFocus, isTrue);
    await away(tester, const Duration(minutes: 2));
    expect(field.hasFocus, isFalse);
    expect(find.bySemanticsLabel('half typed'), findsNothing);
    await type(tester, '2580');
    expect(find.text('half typed'), findsOneWidget);
  });

  testWidgets('setting it up: typed twice; off needs the PIN', (tester) async {
    enrolled = true;
    final container = await start(tester, home: const AppLockScreen());
    await tester.tap(find.byType(SoftSwitch));
    await tester.pumpAndSettle();
    await type(tester, '2580');
    expect(find.text('Type it once more'), findsOneWidget);
    await type(tester, '2581');
    expect(find.textContaining('didn’t match'), findsOneWidget);
    await type(tester, '2580');
    await type(tester, '2580');
    await tester.pumpAndSettle();
    expect(container.read(appLockProvider).on, isTrue);
    expect(container.read(appLockProvider).locked, isFalse);
    expect(container.read(appLockProvider).biometrics, isTrue);
    expect(find.text('Fingerprint or face'), findsOneWidget);
    expect(asked, contains('hideInRecents'));
    // The PIN itself is nowhere on the phone.
    final prefs = container.read(prefsProvider);
    expect(prefs.getKeys().map((k) => '${prefs.get(k)}'), isNot(contains('2580')));

    await tester.tap(find.byType(SoftSwitch).first);
    await tester.pumpAndSettle();
    await type(tester, '1234');
    expect(container.read(appLockProvider).on, isTrue);
    await type(tester, '2580');
    await tester.pumpAndSettle();
    expect(container.read(appLockProvider).on, isFalse);
    expect(prefs.getKeys().where((k) => k.startsWith('app_lock')), isEmpty);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('fits small phones and big text', (tester) async {
    for (final (size, text) in [
      (const Size(320, 568), 1.0),
      (const Size(320, 640), 2.0),
      (const Size(411, 914), 1.5),
    ]) {
      await start(tester, pin: '2580', size: size, text: text);
      expect(tester.takeException(), isNull, reason: '$size $text');
      expect(find.text('0').hitTestable(), findsOneWidget);
      await tester.tap(find.text('Forgot PIN?'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'forgot $size $text');
      expect(find.text('Sign out'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await start(tester, home: const AppLockScreen(), size: size, text: text);
      expect(tester.takeException(), isNull, reason: 'settings $size $text');
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });
}
