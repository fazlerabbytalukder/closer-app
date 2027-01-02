import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/core/services/widget_diagnostics.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/features/chat/chat_outbox.dart';
import 'package:closer_app/features/me/widget_diagnostics_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _healthy = WidgetDeviceStatus(
  notifications: true,
  batteryExempt: true,
  backgroundRestricted: false,
  powerSave: false,
);
const _homeChannel = MethodChannel('home_widget');

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = binding.defaultBinaryMessenger;
  final calls = <String>[];
  var values = <String, Object?>{};
  Map<String, Object?>? device;
  var nativeFails = false;

  setUp(() {
    calls.clear();
    values = {};
    device = {'notifications': false, 'batteryExempt': false, 'backgroundRestricted': true, 'powerSave': true};
    nativeFails = false;
    messenger
      ..setMockMethodCallHandler(WidgetDiagnostics.channel, (call) async {
        calls.add(call.method);
        if (nativeFails) throw PlatformException(code: 'private_native_error');
        return call.method == 'status' ? device : true;
      })
      ..setMockMethodCallHandler(_homeChannel, (call) async {
        final args = call.arguments as Map;
        switch (call.method) {
          case 'saveWidgetData':
            values[args['id'] as String] = args['data'];
            return true;
          case 'getWidgetData':
            return values[args['id']];
          default:
            return true;
        }
      });
  });
  tearDown(() {
    messenger
      ..setMockMethodCallHandler(WidgetDiagnostics.channel, null)
      ..setMockMethodCallHandler(_homeChannel, null);
    AppTheme.useHeadingFontFor('en');
  });

  test('native status preserves disabled flags instead of assuming healthy', () async {
    final status = await WidgetDiagnostics.readStatus();
    expect(status.notifications, false);
    expect(status.batteryExempt, false);
    expect(status.backgroundRestricted, true);
    expect(status.powerSave, true);
    expect(calls, ['status']);
  });

  test('missing status is unknown and a failed native read propagates', () async {
    device = {};
    expect((await WidgetDiagnostics.readStatus()).notifications, isNull);
    device = null;
    await expectLater(WidgetDiagnostics.readStatus(), throwsStateError);
    nativeFails = true;
    await expectLater(WidgetDiagnostics.readStatus(), throwsA(isA<PlatformException>()));
  });

  test('last update is shared with the home-widget store; redraw leaves it unchanged', () async {
    expect(await WidgetDiagnostics.lastUpdate(), isNull);
    final before = DateTime.now().millisecondsSinceEpoch;
    await WidgetBridge.recordDataUpdate();
    final update = (await WidgetDiagnostics.lastUpdate())!;
    expect(update.millisecondsSinceEpoch, greaterThanOrEqualTo(before));
    expect(values.keys, [WidgetKeys.lastDataUpdateAt]);
    await WidgetBridge.updateAll();
    expect(await WidgetDiagnostics.lastUpdate(), update);
  });

  test('malformed saved timestamps are read failures, not a never-synced state', () async {
    values[WidgetKeys.lastDataUpdateAt] = 'invalid';
    await expectLater(WidgetDiagnostics.lastUpdate(), throwsFormatException);
  });

  test('a failed diagnostic write cannot interrupt widget or notification work', () async {
    messenger.setMockMethodCallHandler(_homeChannel, (_) async => throw PlatformException(code: 'unavailable'));
    await WidgetBridge.recordDataUpdate();
    expect(values, isEmpty);
  });

  test('opening settings chooses the requested page and reports failures', () async {
    expect(await WidgetDiagnostics.openSettings(battery: true), true);
    expect(await WidgetDiagnostics.openSettings(battery: false), true);
    expect(calls, ['openBatterySettings', 'openNotificationSettings']);
    nativeFails = true;
    expect(await WidgetDiagnostics.openSettings(battery: true), false);
  });

  testWidgets('native reads have a deadline', (tester) async {
    final pending = Completer<Object?>();
    messenger.setMockMethodCallHandler(WidgetDiagnostics.channel, (_) => pending.future);
    final check = expectLater(WidgetDiagnostics.readStatus(), throwsA(isA<TimeoutException>()));
    await tester.pump(const Duration(seconds: 6));
    await check;
    pending.complete(null);
    await tester.pump();
  });

  testWidgets('saved send counts include failed chat without counting waiting chat twice', (tester) async {
    final waiting = StreamController<int>.broadcast();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          queuedSendsProvider.overrideWith((_) => waiting.stream),
          failedSendsProvider.overrideWith(
            (_) => Stream.value([FailedSend(id: 'f', what: 'note', reason: 'offline', at: DateTime(2026))]),
          ),
          queuedChatProvider.overrideWith(
            (_) => Stream.value([
              (id: 'waiting', draft: const ChatDraft(), queuedAt: DateTime(2026), error: null),
              (id: 'failed', draft: const ChatDraft(), queuedAt: DateTime(2026), error: 'failed'),
            ]),
          ),
        ],
        child: Consumer(
          builder: (_, ref, _) {
            final value = ref.watch(savedSendStatusProvider).value;
            return Directionality(
              textDirection: TextDirection.ltr,
              child: Text(value == null ? 'Loading' : '${value.waiting}:${value.failed}'),
            );
          },
        ),
      ),
    );
    waiting.add(3);
    await tester.pumpAndSettle();
    expect(find.text('3:2'), findsOneWidget);
    waiting.add(1);
    await tester.pumpAndSettle();
    expect(find.text('1:2'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    unawaited(waiting.close());
    await tester.pump();
  });

  Future<void> open(
    WidgetTester tester, {
    Future<WidgetDeviceStatus> Function()? status,
    Future<DateTime?> Function()? lastUpdate,
    AsyncValue<SavedSendStatus> sends = const AsyncData((waiting: 2, failed: 1)),
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          widgetDeviceStatusProvider.overrideWith((_) => status?.call() ?? Future.syncValue(_healthy)),
          widgetLastUpdateProvider.overrideWith(
            (_) => lastUpdate?.call() ?? Future.syncValue(DateTime(2026, 12, 31, 23, 59)),
          ),
          savedSendStatusProvider.overrideWith((_) => sends),
        ],
        child: MaterialApp(
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: const WidgetDiagnosticsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the last saved data time, pending count and notification state', (tester) async {
    // The time goes by the phone’s clock setting, as everywhere in the app.
    addTearDown(tester.platformDispatcher.clearAlwaysUse24HourTestValue);
    tester.platformDispatcher.alwaysUse24HourFormatTestValue = true;
    await open(tester);
    expect(find.text('31 Dec 2026, 23:59'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    tester.platformDispatcher.alwaysUse24HourFormatTestValue = false;
    await open(tester);
    expect(find.textContaining(RegExp(r'31 Dec 2026, 11:59\sPM')), findsOneWidget);
    expect(find.text(englishL10n.diagPendingCount('2', '1')), findsOneWidget);
    await tester.scrollUntilVisible(find.text(englishL10n.diagAllowed), 200);
    expect(find.text(englishL10n.diagAllowed), findsOneWidget);
    await tester.scrollUntilVisible(find.text(englishL10n.diagBatteryExempt), 200);
    expect(find.text(englishL10n.diagBatteryExempt), findsOneWidget);
  });

  for (final (name, status, label) in [
    (
      'restricted',
      const WidgetDeviceStatus(backgroundRestricted: true, powerSave: true),
      englishL10n.diagBatteryRestricted,
    ),
    ('saver', const WidgetDeviceStatus(batteryExempt: true, powerSave: true), englishL10n.diagBatterySaver),
    ('optimized', const WidgetDeviceStatus(batteryExempt: false), englishL10n.diagBatteryOptimized),
    ('unknown', const WidgetDeviceStatus(), englishL10n.diagUnknown),
  ]) {
    testWidgets('battery status: $name', (tester) async {
      await open(tester, status: () async => status);
      await tester.scrollUntilVisible(find.text(englishL10n.diagBattery), 250);
      expect(find.text(label), findsWidgets);
    });
  }

  testWidgets('failed checks never show zero sends or a never-updated claim', (tester) async {
    await open(
      tester,
      status: () async => throw StateError('private failure'),
      lastUpdate: () async => throw StateError('private failure'),
      sends: AsyncError(StateError('private queue failure'), StackTrace.current),
    );
    expect(find.text(englishL10n.diagUnknown), findsWidgets);
    expect(find.text(englishL10n.diagNever), findsNothing);
    expect(find.text(englishL10n.diagPendingCount('0', '0')), findsNothing);
    expect(find.textContaining('private'), findsNothing);
  });

  testWidgets('Check again retries a failed read', (tester) async {
    var attempts = 0;
    await open(
      tester,
      status: () async {
        if (++attempts == 1) throw StateError('unavailable');
        return _healthy;
      },
    );
    await tester.scrollUntilVisible(find.text(englishL10n.diagRefresh), 250);
    await tester.tap(find.text(englishL10n.diagRefresh));
    await tester.pumpAndSettle();
    expect(attempts, 2);
    expect(find.text(englishL10n.diagBatteryExempt), findsOneWidget);
  });

  testWidgets('returning from system settings refreshes the checks automatically', (tester) async {
    var checks = 0;
    await open(
      tester,
      status: () async {
        checks++;
        return _healthy;
      },
    );
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(checks, 2);
  });
}
