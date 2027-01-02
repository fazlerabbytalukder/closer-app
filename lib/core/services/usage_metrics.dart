import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum UsageMilestone { pairingStarted, pairingCompleted, widgetInstalled, firstPhotoReady }

enum MeasuredWork { startup, widgetUpdate }

enum WorkOutcome { success, partial, error, timeout }

/// There is deliberately no API accepting content, identifiers, routes or URLs.
abstract interface class MetricsTransport {
  Future<void> configure(bool enabled);
  Future<void> reset();
  Future<void> event(String name, Map<String, Object> parameters);
}

class FirebaseMetricsTransport implements MetricsTransport {
  FirebaseMetricsTransport({FirebaseAnalytics? analytics}) : _injected = analytics;

  final FirebaseAnalytics? _injected;
  int _revision = 0;
  FirebaseAnalytics get _analytics => _injected ?? FirebaseAnalytics.instance;

  @override
  Future<void> configure(bool enabled) async {
    if (_injected == null && Firebase.apps.isEmpty) throw StateError('Firebase is not ready');
    final revision = ++_revision;
    if (!enabled) await _analytics.setAnalyticsCollectionEnabled(false);
    if (revision != _revision) return;
    await _analytics.setConsent(
      analyticsStorageConsentGranted: enabled,
      adStorageConsentGranted: false,
      adUserDataConsentGranted: false,
      adPersonalizationSignalsConsentGranted: false,
    );
    // A timed-out enable may return after opt-out. It must never re-enable
    // collection once a newer configuration has superseded it.
    if (revision != _revision) return;
    await _analytics.setAnalyticsCollectionEnabled(enabled);
  }

  @override
  Future<void> reset() => _analytics.resetAnalyticsData();

  @override
  Future<void> event(String name, Map<String, Object> parameters) =>
      _analytics.logEvent(name: name, parameters: parameters);
}

class UsageMetrics {
  UsageMetrics({
    required this.transport,
    required this.loadPreferences,
    required this.production,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  static final instance = UsageMetrics(
    transport: FirebaseMetricsTransport(),
    loadPreferences: SharedPreferences.getInstance,
    production:
        kReleaseMode &&
        const String.fromEnvironment('CLOSER_BACKEND', defaultValue: 'firebase') != 'local' &&
        const String.fromEnvironment('CLOSER_EMULATOR_HOST').isEmpty,
  );

  static const consentKey = 'usage_metrics_enabled_v1';
  static const _consentedAt = 'usage_metrics_since_v1';
  static const _pendingPhoto = 'usage_metrics_photo_ready_v1';
  static String _once(UsageMilestone event) => 'usage_metrics_once_v1_${event.name}';

  final MetricsTransport transport;
  final Future<SharedPreferences> Function() loadPreferences;
  final bool production;
  final DateTime Function() _now;
  Future<void> _tail = Future<void>.syncValue(null);
  bool _foreground = false;
  bool _optedOut = false;
  bool? _configured;

  // Only this isolate's foreground session emits milestones. Background FCM
  // writes a pending flag; the foreground claims it, avoiding double counts.
  Future<void> _serial(Future<void> Function() operation) {
    final result = _tail.then((_) => operation());
    return _tail = result.catchError((Object error) {
      debugPrint('Usage measurement unavailable (${error.runtimeType})');
    });
  }

  Future<SharedPreferences> _preferences() async {
    final prefs = await loadPreferences();
    await prefs.reload(); // Consent may have changed in another isolate.
    return prefs;
  }

  bool _allowed(SharedPreferences prefs) => production && !_optedOut && prefs.getBool(consentKey) == true;

  Future<void> _configure(bool enabled) async {
    if (_configured == enabled) return;
    // A failed native call may already have applied some settings.
    _configured = null;
    await transport.configure(enabled).timeout(const Duration(seconds: 3));
    _configured = enabled;
  }

  Future<void> startSession() => _serial(() async {
    _foreground = true;
    final prefs = await _preferences();
    if (!production) return;
    await _configure(_allowed(prefs));
    if (_allowed(prefs)) await _flushPhoto(prefs);
  });

  /// Returns false if consent could not be saved/applied; never blocks startup.
  Future<bool> setConsent(bool enabled) async {
    _optedOut = !enabled; // Stop accepting queued events as soon as opt-out is requested.
    var saved = false;
    await _serial(() async {
      final prefs = await _preferences();
      // Drop buffered observations whenever the consent boundary changes.
      await prefs.remove(_pendingPhoto);
      if (!enabled) {
        final persisted = await prefs.setBool(consentKey, false);
        await prefs.remove(_consentedAt);
        for (final event in UsageMilestone.values) {
          await prefs.remove(_once(event));
        }
        if (production) {
          await _configure(false);
          await transport.reset().timeout(const Duration(seconds: 3));
        }
        if (!persisted) throw StateError('Consent was not saved');
      } else {
        try {
          if (production) await _configure(true);
          if (!await prefs.setInt(_consentedAt, _now().millisecondsSinceEpoch) ||
              !await prefs.setBool(consentKey, true)) {
            throw StateError('Consent was not saved');
          }
        } on Object {
          await prefs.setBool(consentKey, false);
          if (production) await _configure(false);
          rethrow;
        }
      }
      saved = true;
    });
    return saved;
  }

  Future<void> milestone(UsageMilestone event) => _serial(() async {
    if (!_foreground || !production) return;
    final prefs = await _preferences();
    if (!_allowed(prefs)) return;
    if (event == UsageMilestone.pairingCompleted && prefs.getBool(_once(UsageMilestone.pairingStarted)) != true) return;
    await _emitOnce(prefs, event);
  });

  Future<void> _emitOnce(SharedPreferences prefs, UsageMilestone event) async {
    if (prefs.getBool(_once(event)) == true) return;
    await _configure(true);
    await transport
        .event(switch (event) {
          UsageMilestone.pairingStarted => 'pairing_started',
          UsageMilestone.pairingCompleted => 'pairing_completed',
          UsageMilestone.widgetInstalled => 'widget_installed',
          UsageMilestone.firstPhotoReady => 'first_photo_ready',
        }, const {})
        .timeout(const Duration(seconds: 3));
    await prefs.setBool(_once(event), true);
  }

  /// Receipt here means a photo's bytes and widget data are ready on this
  /// phone. It cannot prove a launcher rendered it or a person saw it.
  Future<void> photoReady(DateTime? sentAt) => _serial(() async {
    if (!production || sentAt == null) return;
    final prefs = await _preferences();
    final since = prefs.getInt(_consentedAt);
    if (!_allowed(prefs) || since == null || sentAt.millisecondsSinceEpoch < since) return;
    if (prefs.getBool(_once(UsageMilestone.firstPhotoReady)) == true) return;
    await prefs.setBool(_pendingPhoto, true);
    if (_foreground) await _flushPhoto(prefs);
  });

  Future<void> _flushPhoto(SharedPreferences prefs) async {
    if (prefs.getBool(_pendingPhoto) != true) return;
    await _emitOnce(prefs, UsageMilestone.firstPhotoReady);
    await prefs.remove(_pendingPhoto);
  }

  Future<void> timing(MeasuredWork work, WorkOutcome outcome, Duration duration) => _serial(() async {
    if (!_foreground || !production) return;
    final prefs = await _preferences();
    if (!_allowed(prefs)) return;
    await _configure(true);
    final ms = duration.inMilliseconds;
    await transport
        .event(work == MeasuredWork.startup ? 'app_startup' : 'widget_update', {
          'outcome': outcome.name,
          'duration_bucket': ms < 1000
              ? 'under_1s'
              : ms < 3000
              ? '1_to_3s'
              : ms < 10000
              ? '3_to_10s'
              : ms < 30000
              ? '10_to_30s'
              : '30s_plus',
        })
        .timeout(const Duration(seconds: 3));
  });
}
