import 'dart:async';
import 'dart:math' as math;

import 'package:closer_app/app/app.dart';
import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/app_startup.dart';
import 'package:closer_app/core/services/crash_reporting.dart';
import 'package:closer_app/core/services/usage_metrics.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/chat/chat_heads.dart';
import 'package:closer_app/features/lock/app_lock_gate.dart';
import 'package:closer_app/features/onboarding/intro_screens.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Owns the handover from splash/recovery to the initialized application.
class StartupApp extends StatefulWidget {
  const StartupApp({
    super.key,
    this.bubble = false,
    this.initializer,
    this.readyBuilder,
    this.timeout = const Duration(seconds: 30),
  });

  final bool bubble;
  final StartupInitializer? initializer;
  final Widget Function(StartupData)? readyBuilder;
  final Duration timeout;

  @override
  State<StartupApp> createState() => _StartupAppState();
}

class _StartupAppState extends State<StartupApp> {
  late final _initializer = widget.initializer ?? StartupInitializer(bubble: widget.bubble);
  StartupData? _data;
  bool _loading = false;
  bool _timedOut = false;
  Timer? _deadline;
  int _attempt = 0;
  Stopwatch _startupWatch = Stopwatch();

  @override
  void initState() {
    super.initState();
    if (!widget.bubble) {
      WidgetsBinding.instance.addPostFrameCallback((_) => SplashGate.started = DateTime.now());
    }
    unawaited(_retry());
  }

  Future<void> _retry() async {
    if (_loading) return;
    final attempt = ++_attempt;
    _startupWatch = Stopwatch()..start();
    setState(() {
      _loading = true;
      _timedOut = false;
    });
    _deadline = Timer(widget.timeout, () {
      if (!mounted || attempt != _attempt) return;
      // The native operation cannot be cancelled. Ignore its late result;
      // Retry can join it safely instead of creating a second backend.
      _attempt++;
      _failed(TimeoutException('App startup timed out'), StackTrace.current);
    });
    try {
      final data = await _initializer.load();
      if (!mounted || attempt != _attempt) return;
      _deadline?.cancel();
      _measureStartup(WorkOutcome.success);
      setState(() {
        _data = data;
        _loading = false;
      });
    } on Object catch (error, stack) {
      if (!mounted || attempt != _attempt) return;
      _deadline?.cancel();
      _failed(error, stack);
    }
  }

  void _failed(Object error, StackTrace stack) {
    _measureStartup(error is TimeoutException ? WorkOutcome.timeout : WorkOutcome.error);
    // Internal exception details belong in diagnostics, never in this UI.
    debugPrint('Startup failed (${error.runtimeType})');
    unawaited(reportStartupFailure(error, stack));
    setState(() {
      _loading = false;
      _timedOut = error is TimeoutException;
    });
  }

  void _measureStartup(WorkOutcome outcome) {
    if (widget.bubble) return;
    final elapsed = _startupWatch.elapsed;
    unawaited(
      UsageMetrics.instance.startSession().then(
        (_) => UsageMetrics.instance.timing(MeasuredWork.startup, outcome, elapsed),
      ),
    );
  }

  @override
  void dispose() {
    _attempt++;
    _deadline?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = _data;
    if (data != null) {
      return widget.readyBuilder?.call(data) ??
          ProviderScope(
            overrides: [
              backendProvider.overrideWithValue(data.backend),
              prefsProvider.overrideWithValue(data.preferences),
            ],
            child: AppLockWatch(child: widget.bubble ? const BubbleChatApp() : const CloserApp()),
          );
    }
    final prefs = _initializer.preferences;
    final phoneLanguage = WidgetsBinding.instance.platformDispatcher.locales
        .map((locale) => AppLanguage.available.where((language) => language.name == locale.languageCode).firstOrNull)
        .nonNulls
        .firstOrNull;
    final locale = prefs == null ? (phoneLanguage ?? AppLanguage.en).locale : Locale(backgroundL10n(prefs).localeName);
    AppTheme.useHeadingFontFor(locale.languageCode);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: [for (final language in AppLanguage.available) language.locale],
      localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      theme: AppTheme.build(Brightness.light, PairMode.couple),
      darkTheme: AppTheme.build(Brightness.dark, PairMode.couple),
      themeMode: switch (prefs?.getString('theme_mode')) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      },
      builder: (_, child) => StatusBarIcons(child: child!),
      home: _loading
          ? const SplashScreen()
          : StartupErrorScreen(timedOut: _timedOut, onRetry: () => unawaited(_retry())),
    );
  }
}

class StartupErrorScreen extends StatelessWidget {
  const StartupErrorScreen({required this.timedOut, required this.onRetry, super.key});

  final bool timedOut;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: math.max(0, box.maxHeight - 48)),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(child: Image.asset('assets/together/streak_mascot.png', width: 112, height: 122)),
                      const SizedBox(height: 24),
                      Semantics(
                        liveRegion: true,
                        child: Column(
                          children: [
                            Text(l10n.startupTitle, textAlign: TextAlign.center, style: context.tt.headlineSmall),
                            const SizedBox(height: 12),
                            Text(
                              timedOut ? l10n.startupTimeoutBody : l10n.startupErrorBody,
                              textAlign: TextAlign.center,
                              style: context.tt.bodyLarge?.copyWith(color: context.cc.muted),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      PillButton(label: l10n.commonTryAgain, icon: AppIcons.refresh, onPressed: onRetry),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
