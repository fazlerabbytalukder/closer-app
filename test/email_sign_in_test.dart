// Email and password: a new account, signing in (Google Play's reviewers do)
// and a forgotten password.
import 'dart:async';
import 'dart:convert';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/onboarding/email_sign_in_screen.dart';
import 'package:closer_app/features/onboarding/onboarding_screens.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Backend extends Fake implements CloserBackend {
  _Backend({this.isSimulated = false});

  @override
  final bool isSimulated;

  final tries = <(String, String)>[];
  final Completer<void> answer = Completer<void>();

  @override
  Future<void> signInWithEmail(String email, String password) {
    tries.add((email, password));
    return answer.future;
  }

  final made = <(String, String)>[];
  final resets = <String>[];

  @override
  Future<void> signUpWithEmail(String email, String password) async => made.add((email, password));

  @override
  Future<void> sendPasswordReset(String email) async => resets.add(email);
}

/// The app's own fonts: with the test font nothing fits where it does on a phone.
Future<void> _loadFonts() async {
  final families = json.decode(await rootBundle.loadString('FontManifest.json')) as List<dynamic>;
  for (final f in families.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(f['family'] as String);
    for (final a in (f['fonts'] as List<dynamic>).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(a['asset'] as String));
    }
    await loader.load();
  }
}

Future<ProviderContainer> _open(
  WidgetTester tester,
  _Backend backend, {
  String at = '/email',
  double width = 411,
  double height = 914,
  double text = 1,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, height);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [backendProvider.overrideWithValue(backend), prefsProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  final router = GoRouter(
    initialLocation: at,
    routes: [
      GoRoute(path: '/welcome', builder: (_, _) => const WelcomeScreen()),
      GoRoute(path: '/email', builder: (_, _) => const EmailSignInScreen()),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: AppTheme.build(Brightness.light, PairMode.couple),
        darkTheme: AppTheme.build(Brightness.dark, PairMode.couple),
        themeMode: brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(text)),
          child: child!,
        ),
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  return container;
}

PillButton _button(WidgetTester tester) => tester.widget(find.byType(PillButton));

void main() {
  setUpAll(_loadFonts);

  testWidgets('the first screen leads to it, except in the offline demo', (tester) async {
    await _open(tester, _Backend(), at: '/welcome');
    await tester.ensureVisible(find.text('Sign in or sign up with email'));
    await tester.tap(find.text('Sign in or sign up with email'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(EmailSignInScreen), findsOneWidget);
  });

  testWidgets('Terms and Privacy Policy open their pages', (tester) async {
    final opened = <Object?>[];
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'launch') opened.add((call.arguments as Map)['url']);
      return true;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    await _open(tester, _Backend(), at: '/welcome');
    for (final link in ['Terms', 'Privacy Policy']) {
      await tester.tapOnText(find.textRange.ofSubstring(link));
      await tester.pump();
    }
    expect(opened, ['https://duosy-f5bc2.web.app/terms', 'https://duosy-f5bc2.web.app/privacy']);
  });

  testWidgets('no email sign-in in the offline demo', (tester) async {
    await _open(tester, _Backend(isSimulated: true), at: '/welcome');
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.textContaining('with email'), findsNothing);
  });

  testWidgets('signs in with what was typed and holds the router until it is ready', (tester) async {
    final backend = _Backend();
    final container = await _open(tester, backend);
    expect(_button(tester).onPressed, isNull, reason: 'nothing typed yet');
    await tester.enterText(find.widgetWithText(TextField, 'Email'), 'reviewer@example.com');
    expect(_button(tester).onPressed, isNull);
    await tester.enterText(find.widgetWithText(TextField, 'Password'), 'local-test-only');
    await tester.pump();
    await tester.tap(find.byType(PillButton));
    await tester.pump();
    expect(backend.tries, [('reviewer@example.com', 'local-test-only')]);
    expect(container.read(emailSigningInProvider), isTrue);
    expect(find.textContaining('Getting your account ready'), findsOneWidget);

    backend.answer.complete();
    await tester.pump();
    await tester.pump();
    expect(container.read(emailSigningInProvider), isFalse);
  });

  testWidgets('a wrong password says so and can be tried again', (tester) async {
    final backend = _Backend();
    final container = await _open(tester, backend);
    await tester.enterText(find.widgetWithText(TextField, 'Email'), 'reviewer@example.com');
    await tester.enterText(find.widgetWithText(TextField, 'Password'), 'wrong');
    await tester.pump();
    await tester.tap(find.byType(PillButton));
    backend.answer.completeError(const CloserException('That email or password isn’t right.'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('That email or password isn’t right.'), findsOneWidget);
    expect(container.read(emailSigningInProvider), isFalse);
    expect(_button(tester).onPressed, isNotNull);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a new account needs a real address and 8 characters', (tester) async {
    final backend = _Backend();
    await _open(tester, backend);
    await tester.tap(find.text('New here? Create an account'));
    await tester.pump();
    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Forgot password?'), findsNothing);
    await tester.enterText(find.widgetWithText(TextField, 'Email'), 'someone@example');
    await tester.enterText(find.widgetWithText(TextField, 'Password'), 'longenough');
    await tester.pump();
    expect(_button(tester).onPressed, isNull, reason: 'no such address');
    await tester.enterText(find.widgetWithText(TextField, 'Email'), 'someone@example.com');
    await tester.enterText(find.widgetWithText(TextField, 'Password'), 'short12');
    await tester.pump();
    expect(_button(tester).onPressed, isNull, reason: 'too short');
    await tester.enterText(find.widgetWithText(TextField, 'Password'), 'longenough');
    await tester.pump();
    await tester.tap(find.byType(PillButton));
    await tester.pump();
    expect(backend.made, [('someone@example.com', 'longenough')]);
    expect(backend.tries, isEmpty);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a forgotten password: a link to the typed address', (tester) async {
    final backend = _Backend();
    await _open(tester, backend);
    await tester.tap(find.text('Forgot password?'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(backend.resets, isEmpty);
    expect(find.textContaining('Type your email first'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Email'), 'someone@example.com');
    await tester.tap(find.text('Forgot password?'));
    await tester.pump(const Duration(seconds: 1));
    expect(backend.resets, ['someone@example.com']);
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('a link is on its way'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('the password is hidden until asked for', (tester) async {
    await _open(tester, _Backend());
    TextField password() => tester.widget(find.widgetWithText(TextField, 'Password'));
    expect(password().obscureText, isTrue);
    await tester.tap(find.text('Show'));
    await tester.pump();
    expect(password().obscureText, isFalse);
  });

  for (final brightness in Brightness.values) {
    for (final (width, height, text) in [(320.0, 640.0, 1.0), (360.0, 640.0, 2.0), (411.0, 914.0, 1.0)]) {
      testWidgets('fits $width × $height, text ×$text, ${brightness.name}', (tester) async {
        for (final at in ['/welcome', '/email']) {
          await _open(tester, _Backend(), at: at, width: width, height: height, text: text, brightness: brightness);
          expect(tester.takeException(), isNull, reason: at);
          if (at == '/email') {
            await tester.ensureVisible(find.text('New here? Create an account'));
            await tester.pump();
            await tester.tap(find.text('New here? Create an account'));
            await tester.pump();
            expect(tester.takeException(), isNull, reason: 'new account');
          }
        }
      });
    }
  }
}
