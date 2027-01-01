import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/app_lock.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/lock/pin_pad.dart';
import 'package:closer_app/features/me/settings_screens.dart' show signOutOfPhone;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The PIN page is up: there is a PIN, and someone is signed in to protect.
final appLockedProvider = Provider<bool>(
  (ref) => ref.watch(appLockProvider).locked && ref.watch(authUidProvider).value != null,
);

/// Tells the lock when the app leaves and comes back. Wraps the whole app, so
/// it hears the back button first: behind the PIN page, back must not close
/// the page that was open.
class AppLockWatch extends ConsumerStatefulWidget {
  const AppLockWatch({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<AppLockWatch> createState() => _AppLockWatchState();
}

class _AppLockWatchState extends ConsumerState<AppLockWatch> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ref.listenManual(appLockProvider.select((l) => l.on), (was, on) {
      if (on || was != null) unawaited(Biometrics.hideInRecents(hide: on));
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final lock = ref.read(appLockProvider.notifier);
    switch (state) {
      // "Inactive" alone is only something on top: the fingerprint prompt, a
      // permission question, the notification shade.
      case AppLifecycleState.hidden || AppLifecycleState.paused:
        lock.left();
      case AppLifecycleState.inactive:
        lock.back();
      case AppLifecycleState.resumed:
        lock.back();
        unawaited(lock.reload());
      case AppLifecycleState.detached:
    }
  }

  @override
  Future<bool> didPopRoute() async {
    if (!ref.read(appLockedProvider)) return false;
    unawaited(SystemNavigator.pop());
    return true;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// [child], under the PIN page while locked. It stays as it was: what was
/// half typed is still there after.
class AppLockGate extends ConsumerWidget {
  const AppLockGate({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locked = ref.watch(appLockedProvider);
    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeSemantics(
          excluding: locked,
          child: ExcludeFocus(excluding: locked, child: child),
        ),
        // Its own messenger: a new message's banner must not show here.
        if (locked) const ScaffoldMessenger(child: _LockPage()),
      ],
    );
  }
}

class _LockPage extends ConsumerStatefulWidget {
  const _LockPage();

  @override
  ConsumerState<_LockPage> createState() => _LockPageState();
}

class _LockPageState extends ConsumerState<_LockPage> with WidgetsBindingObserver {
  /// The fingerprint prompt is up, or was already turned down this time.
  bool _asking = false;
  bool _asked = false;
  bool _forgot = false;
  bool _signingOut = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.paused) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _askOnce());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_asking) return;
    // Asked again after really leaving, not each time the prompt closes.
    if (state == AppLifecycleState.paused) _asked = false;
    if (state == AppLifecycleState.resumed) _askOnce();
  }

  void _askOnce() {
    final state = WidgetsBinding.instance.lifecycleState;
    if (_asked || !mounted || (state != null && state != AppLifecycleState.resumed)) return;
    unawaited(_biometrics());
  }

  Future<void> _biometrics() async {
    if (_asking || !ref.read(appLockProvider).biometrics) return;
    _asking = _asked = true;
    final ok = await Biometrics.confirm(context.l10n.lkOpen, usePin: context.l10n.content('Use PIN'));
    _asking = false;
    if (ok && mounted) ref.read(appLockProvider.notifier).unlock();
  }

  Future<String?> _try(String pin) async {
    final l10n = context.l10n;
    final lock = ref.read(appLockProvider.notifier);
    if (await lock.check(pin)) {
      lock.unlock();
      return null;
    }
    return lock.wait > Duration.zero ? l10n.lkTooMany(waitText(lock.wait, l10n)) : l10n.lkWrong;
  }

  Future<void> _signOut() async {
    setState(() => _signingOut = true);
    try {
      await signOutOfPhone(ref);
    } on Object catch (e) {
      debugPrint('sign out from the lock: $e');
    }
    if (mounted) setState(() => _signingOut = false);
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
            child: _forgot
                ? _ForgotPin(busy: _signingOut, onSignOut: _signOut, onBack: () => setState(() => _forgot = false))
                : PinPad(
                    title: context.l10n.lkLocked,
                    subtitle: context.l10n.lkEnter,
                    onPin: _try,
                    onBiometrics: ref.watch(appLockProvider).biometrics ? () => unawaited(_biometrics()) : null,
                    footer: TextButton(
                      onPressed: () => setState(() => _forgot = true),
                      child: Text(context.l10n.lkForgot),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

/// No dialog here: the page sits above the app's pages, where dialogs open.
class _ForgotPin extends StatelessWidget {
  const _ForgotPin({required this.busy, required this.onSignOut, required this.onBack});

  final bool busy;
  final VoidCallback onSignOut;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      child: Column(
        children: [
          Image.asset('assets/together/streak_mascot.png', width: 96, height: 106),
          const SizedBox(height: 20),
          Text(context.l10n.lkForgotYour, textAlign: TextAlign.center, style: context.tt.headlineSmall),
          const SizedBox(height: 10),
          Text(
            context.l10n.lkForgotBody,
            textAlign: TextAlign.center,
            style: context.tt.bodyLarge?.copyWith(color: context.cc.muted),
          ),
          const SizedBox(height: 28),
          if (busy)
            const SizedBox(height: 56, child: Center(child: AppLoader()))
          else
            PillButton(label: context.l10n.signOut, onPressed: onSignOut),
          const SizedBox(height: 8),
          TextButton(onPressed: busy ? null : onBack, child: Text(context.l10n.commonBack)),
        ],
      ),
    ),
  );
}
