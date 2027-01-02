import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/usage_metrics.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/features/me/usage_metrics_setting.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Transport implements MetricsTransport {
  final enabled = <bool>[];
  final events = <({String name, Map<String, Object> parameters})>[];
  int resets = 0;
  bool failEnable = false;
  bool failEvent = false;
  Completer<void>? blocked;

  @override
  Future<void> configure(bool value) async {
    enabled.add(value);
    if (value && failEnable) throw StateError('private transport failure');
    if (blocked != null) await blocked!.future;
  }

  @override
  Future<void> reset() async => resets++;

  @override
  Future<void> event(String name, Map<String, Object> parameters) async {
    if (failEvent) throw StateError('private transport failure');
    events.add((name: name, parameters: parameters));
  }
}

class _DelayedAnalytics extends Fake implements FirebaseAnalytics {
  final consent = Completer<void>();
  final collection = <bool>[];

  @override
  Future<void> setConsent({
    bool? adStorageConsentGranted,
    bool? analyticsStorageConsentGranted,
    bool? adPersonalizationSignalsConsentGranted,
    bool? adUserDataConsentGranted,
    bool? functionalityStorageConsentGranted,
    bool? personalizationStorageConsentGranted,
    bool? securityStorageConsentGranted,
  }) async {
    if (analyticsStorageConsentGranted == true) await consent.future;
  }

  @override
  Future<void> setAnalyticsCollectionEnabled(bool enabled) async => collection.add(enabled);
}

class _ReadOnlyPreferences extends Fake implements SharedPreferences {
  @override
  Future<void> reload() async {}
  @override
  bool? getBool(String key) => key == UsageMetrics.consentKey;
  @override
  Future<bool> setBool(String key, bool value) async => false;
  @override
  Future<bool> remove(String key) async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SharedPreferences prefs;
  late _Transport transport;
  late UsageMetrics metrics;
  final now = DateTime(2027, 1, 2, 12);

  UsageMetrics create({bool production = true}) =>
      UsageMetrics(transport: transport, loadPreferences: () async => prefs, production: production, now: () => now);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    transport = _Transport();
    metrics = create();
  });

  Future<void> optIn() async {
    expect(await metrics.setConsent(true), true);
    await metrics.startSession();
  }

  test('default-off sends no custom events and disables collection', () async {
    await metrics.startSession();
    await metrics.milestone(UsageMilestone.pairingStarted);
    await metrics.timing(MeasuredWork.startup, WorkOutcome.success, const Duration(seconds: 2));
    await metrics.photoReady(now);
    expect(transport.events, isEmpty);
    expect(transport.enabled, [false]);
    expect(prefs.getBool(UsageMetrics.consentKey), isNot(true));
  });

  test('test/demo/emulator instrumentation stays silent even with saved consent', () async {
    metrics = create(production: false);
    await optIn();
    await metrics.milestone(UsageMilestone.widgetInstalled);
    await metrics.timing(MeasuredWork.startup, WorkOutcome.error, Duration.zero);
    expect(transport.events, isEmpty);
    expect(transport.enabled, isEmpty);
  });

  test('concurrent duplicate milestone calls emit once', () async {
    await optIn();
    await Future.wait(List.generate(20, (_) => metrics.milestone(UsageMilestone.widgetInstalled)));
    expect(transport.events.map((e) => e.name), ['widget_installed']);
    expect(transport.events.single.parameters, isEmpty);
  });

  test('a new session retains milestone deduplication', () async {
    await optIn();
    await metrics.milestone(UsageMilestone.widgetInstalled);
    metrics = create();
    await metrics.startSession();
    await metrics.milestone(UsageMilestone.widgetInstalled);
    expect(transport.events.length, 1);
  });

  test('existing pairs do not become measured pairing conversions', () async {
    await optIn();
    await metrics.milestone(UsageMilestone.pairingCompleted);
    expect(transport.events, isEmpty);
    await metrics.milestone(UsageMilestone.pairingStarted);
    await metrics.milestone(UsageMilestone.pairingCompleted);
    await metrics.milestone(UsageMilestone.pairingCompleted);
    expect(transport.events.map((e) => e.name), ['pairing_started', 'pairing_completed']);
  });

  test('photos without consent or with a pre-consent timestamp are excluded', () async {
    await metrics.photoReady(now);
    await optIn();
    await metrics.photoReady(null);
    await metrics.photoReady(now.subtract(const Duration(seconds: 1)));
    expect(transport.events, isEmpty);
    await metrics.photoReady(now);
    await metrics.photoReady(now.add(const Duration(minutes: 1)));
    expect(transport.events.map((e) => e.name), ['first_photo_ready']);
  });

  test('background photo observations emit only when claimed by the foreground', () async {
    await optIn();
    final background = create();
    await background.photoReady(now);
    await background.photoReady(now);
    expect(transport.events, isEmpty);
    await metrics.startSession();
    await metrics.photoReady(now);
    expect(transport.events.map((e) => e.name), ['first_photo_ready']);
  });

  test('opt-out drops buffered observations and prevents future custom events', () async {
    await optIn();
    await create().photoReady(now);
    expect(await metrics.setConsent(false), true);
    expect(prefs.getBool(UsageMetrics.consentKey), false);
    await metrics.startSession();
    await metrics.milestone(UsageMilestone.widgetInstalled);
    expect(transport.events, isEmpty);
    expect(transport.resets, 1);
    await optIn();
    expect(transport.events, isEmpty);
  });

  test('another isolate sees withdrawal after reloading preferences', () async {
    await optIn();
    final other = create();
    await other.startSession();
    await metrics.setConsent(false);
    await other.milestone(UsageMilestone.widgetInstalled);
    await other.photoReady(now);
    expect(transport.events, isEmpty);
  });

  test('failed opt-in rolls back and does not accept custom events', () async {
    await metrics.startSession();
    transport.failEnable = true;
    expect(await metrics.setConsent(true), false);
    expect(prefs.getBool(UsageMetrics.consentKey), false);
    expect(transport.enabled.last, false);
    await metrics.startSession();
    await metrics.milestone(UsageMilestone.widgetInstalled);
    expect(transport.events, isEmpty);
  });

  test('transport failures are contained and do not mark milestones as recorded', () async {
    await optIn();
    transport.failEvent = true;
    await metrics.milestone(UsageMilestone.widgetInstalled);
    transport.failEvent = false;
    await metrics.milestone(UsageMilestone.widgetInstalled);
    expect(transport.events.map((e) => e.name), ['widget_installed']);
  });

  test('a late SDK enable cannot override a newer opt-out', () async {
    final sdk = _DelayedAnalytics();
    final native = FirebaseMetricsTransport(analytics: sdk);
    await native.configure(false);
    final enabling = native.configure(true);
    await native.configure(false);
    sdk.consent.complete();
    await enabling;
    expect(sdk.collection, everyElement(false));
  });

  test('a failed opt-out save still disables collection and reports failure', () async {
    prefs = _ReadOnlyPreferences();
    await metrics.startSession();
    expect(await metrics.setConsent(false), false);
    await metrics.startSession();
    await metrics.milestone(UsageMilestone.widgetInstalled);
    expect(transport.enabled.last, false);
    expect(transport.events, isEmpty);
    expect(transport.resets, 1);
  });

  test('timing payloads contain only bounded outcomes and duration buckets', () async {
    await optIn();
    for (final (ms, bucket) in [
      (0, 'under_1s'),
      (999, 'under_1s'),
      (1000, '1_to_3s'),
      (3000, '3_to_10s'),
      (10000, '10_to_30s'),
      (30000, '30s_plus'),
    ]) {
      await metrics.timing(MeasuredWork.startup, WorkOutcome.success, Duration(milliseconds: ms));
      expect(transport.events.last.parameters, {'outcome': 'success', 'duration_bucket': bucket});
    }
    await metrics.timing(MeasuredWork.widgetUpdate, WorkOutcome.partial, const Duration(days: 1));
    expect(transport.events.last.name, 'widget_update');
    expect(transport.events.last.parameters, {'outcome': 'partial', 'duration_bucket': '30s_plus'});
  });

  testWidgets('a stuck SDK initialization has a deadline and does not escape', (tester) async {
    metrics = create();
    await prefs.setBool(UsageMetrics.consentKey, true);
    transport.blocked = Completer<void>();
    final pending = metrics.startSession();
    for (var i = 0; i < 20 && transport.enabled.isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 1));
    }
    expect(transport.enabled, [true]);
    await tester.pump(const Duration(seconds: 4));
    await pending;
    transport.blocked!.complete();
    await tester.pump();
  });

  testWidgets('the optional control starts off, opts in, and can be turned off', (tester) async {
    metrics = create();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [prefsProvider.overrideWithValue(prefs), usageMetricsServiceProvider.overrideWithValue(metrics)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          home: const Scaffold(body: UsageMetricsSetting(pairing: true)),
        ),
      ),
    );
    expect(tester.widget<Switch>(find.byType(Switch)).value, false);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(prefs.getBool(UsageMetrics.consentKey), true);
    expect(tester.widget<Switch>(find.byType(Switch)).value, true);
    expect(transport.events.map((e) => e.name), ['pairing_started']);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(prefs.getBool(UsageMetrics.consentKey), false);
    expect(transport.resets, 1);
  });
}
