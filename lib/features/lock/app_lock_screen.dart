import 'dart:async';

import 'package:closer_app/core/services/app_lock.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/lock/pin_pad.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

final _biometricsProvider = FutureProvider.autoDispose<bool>((ref) => Biometrics.available());

/// Settings → App lock: on or off, fingerprint, how soon it asks, new PIN.
class AppLockScreen extends ConsumerWidget {
  const AppLockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lock = ref.watch(appLockProvider);
    final notifier = ref.read(appLockProvider.notifier);
    final canUseBiometrics = ref.watch(_biometricsProvider).value ?? false;

    Future<void> toggle() async {
      if (lock.on) {
        if (!await _confirmPin(context, notifier, 'Enter your PIN to turn the lock off')) return;
        await notifier.turnOff();
        if (context.mounted) showToast(context, 'App lock is off');
        return;
      }
      final pin = await _newPin(context);
      if (pin == null) return;
      final fingerprint = await Biometrics.available();
      await notifier.setPin(pin);
      await notifier.setBiometrics(on: fingerprint);
      if (context.mounted) showToast(context, 'App lock is on');
    }

    Future<void> change() async {
      if (!await _confirmPin(context, notifier, 'Enter your PIN now') || !context.mounted) return;
      final pin = await _newPin(context);
      if (pin == null) return;
      await notifier.setPin(pin);
      if (context.mounted) showToast(context, 'PIN changed');
    }

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PlainPageHeader(title: 'App lock', boxed: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              children: [
                _Row(
                  icon: AppIcons.lock,
                  tone: SoftTone.mint,
                  title: 'Lock Duosy',
                  subtitle: 'Ask for a PIN to open it on this phone',
                  onTap: () => unawaited(toggle()),
                  trailing: SoftSwitch(value: lock.on, onChanged: (_) => unawaited(toggle())),
                ),
                if (lock.on) ...[
                  if (canUseBiometrics)
                    _Row(
                      icon: AppIcons.fingerprint,
                      tone: SoftTone.violet,
                      title: 'Fingerprint or face',
                      subtitle: 'Quicker than the PIN, which still works',
                      onTap: () => unawaited(notifier.setBiometrics(on: !lock.biometrics)),
                      trailing: SoftSwitch(
                        value: lock.biometrics,
                        onChanged: (v) => unawaited(notifier.setBiometrics(on: v)),
                      ),
                    ),
                  _Row(
                    icon: AppIcons.key,
                    tone: SoftTone.yellow,
                    title: 'Change PIN',
                    onTap: () => unawaited(change()),
                    trailing: AppIcon(AppIcons.chevronRight, size: 20, color: context.cc.muted),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 14, 4, 10),
                    child: Text('Ask again after leaving', style: context.tt.titleSmall),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final d in AppLock.delays)
                        ChoiceChip(
                          label: Text(switch (d.inMinutes) {
                            0 => 'Right away',
                            1 => '1 minute',
                            final m => '$m minutes',
                          }),
                          selected: lock.after == d,
                          onSelected: (_) => unawaited(notifier.setAfter(d)),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 18),
                Text(
                  'Widgets and notifications still show on your home and lock screen. '
                  'Forgot your PIN? Signing in again turns the lock off.',
                  style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.tone,
    required this.title,
    required this.onTap,
    required this.trailing,
    this.subtitle,
  });

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Widget trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Material(
      color: context.cc.card,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              IconTile(icon: icon, tone: tone, size: 42, filled: true),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.tt.titleSmall),
                    if (subtitle != null)
                      Text(subtitle!, style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.35)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              trailing,
            ],
          ),
        ),
      ),
    ),
  );
}

/// The PIN they have now; false when they went back.
Future<bool> _confirmPin(BuildContext context, AppLock lock, String title) async =>
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (context) => _PinPage(
          child: PinPad(
            title: title,
            onPin: (pin) async {
              if (await lock.check(pin)) {
                if (context.mounted) Navigator.pop(context, true);
                return null;
              }
              return lock.wait > Duration.zero
                  ? 'Too many tries. Try again in ${waitText(lock.wait)}.'
                  : 'That’s not your PIN';
            },
          ),
        ),
      ),
    ) ??
    false;

/// A new PIN, typed twice; null when they went back.
Future<String?> _newPin(BuildContext context) =>
    Navigator.of(context).push<String>(MaterialPageRoute(builder: (_) => const _NewPin()));

class _NewPin extends StatefulWidget {
  const _NewPin();

  @override
  State<_NewPin> createState() => _NewPinState();
}

class _NewPinState extends State<_NewPin> {
  String? _first;

  @override
  Widget build(BuildContext context) => _PinPage(
    child: PinPad(
      title: _first == null ? 'Choose a PIN' : 'Type it once more',
      subtitle: _first == null ? '4 digits you’ll remember' : 'To be sure it’s right',
      onPin: (pin) async {
        if (_first == null) {
          setState(() => _first = pin);
          return null;
        }
        if (_first == pin) {
          Navigator.pop(context, pin);
          return null;
        }
        setState(() => _first = null);
        return 'Those didn’t match. Choose a PIN again.';
      },
    ),
  );
}

class _PinPage extends StatelessWidget {
  const _PinPage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        const PlainPageHeader(title: 'App lock', boxed: true),
        Expanded(
          child: SafeArea(
            top: false,
            child: Padding(padding: const EdgeInsets.fromLTRB(24, 0, 24, 8), child: child),
          ),
        ),
      ],
    ),
  );
}
