import 'dart:async';

import 'package:closer_app/core/l10n/l10n.dart';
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
        if (!await _confirmPin(context, notifier, context.l10n.lkOffPin)) return;
        await notifier.turnOff();
        if (context.mounted) showToast(context, context.l10n.lkOff);
        return;
      }
      final pin = await _newPin(context);
      if (pin == null) return;
      final fingerprint = await Biometrics.available();
      await notifier.setPin(pin);
      await notifier.setBiometrics(on: fingerprint);
      if (context.mounted) showToast(context, context.l10n.lkOn);
    }

    Future<void> change() async {
      if (!await _confirmPin(context, notifier, context.l10n.lkNow) || !context.mounted) return;
      final pin = await _newPin(context);
      if (pin == null) return;
      await notifier.setPin(pin);
      if (context.mounted) showToast(context, context.l10n.lkChanged);
    }

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PlainPageHeader(title: context.l10n.lkTitle, boxed: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              children: [
                _Row(
                  icon: AppIcons.lock,
                  tone: SoftTone.mint,
                  title: context.l10n.lkLock,
                  subtitle: context.l10n.lkAsk,
                  onTap: () => unawaited(toggle()),
                  trailing: SoftSwitch(value: lock.on, onChanged: (_) => unawaited(toggle())),
                ),
                if (lock.on) ...[
                  if (canUseBiometrics)
                    _Row(
                      icon: AppIcons.fingerprint,
                      tone: SoftTone.violet,
                      title: context.l10n.lkFinger,
                      subtitle: context.l10n.lkQuicker,
                      onTap: () => unawaited(notifier.setBiometrics(on: !lock.biometrics)),
                      trailing: SoftSwitch(
                        value: lock.biometrics,
                        onChanged: (v) => unawaited(notifier.setBiometrics(on: v)),
                      ),
                    ),
                  _Row(
                    icon: AppIcons.key,
                    tone: SoftTone.yellow,
                    title: context.l10n.lkChange,
                    onTap: () => unawaited(change()),
                    trailing: AppIcon(AppIcons.chevronRight, size: 20, color: context.cc.muted),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 14, 4, 10),
                    child: Text(context.l10n.lkAgain, style: context.tt.titleSmall),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final d in AppLock.delays)
                        ChoiceChip(
                          label: Text(switch (d.inMinutes) {
                            0 => context.l10n.lkRight,
                            final m => context.l10n.waitMinutes(m),
                          }),
                          selected: lock.after == d,
                          onSelected: (_) => unawaited(notifier.setAfter(d)),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 18),
                Text(
                  context.l10n.lkWidgets,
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
              final l10n = context.l10n;
              if (await lock.check(pin)) {
                if (context.mounted) Navigator.pop(context, true);
                return null;
              }
              return lock.wait > Duration.zero ? l10n.lkTooMany(waitText(lock.wait, l10n)) : l10n.lkWrong;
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
      title: _first == null ? context.l10n.lkChoose : context.l10n.lkOnce,
      subtitle: _first == null ? context.l10n.lk4 : context.l10n.lkSure,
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
        return context.l10n.lkNoMatch;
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
        PlainPageHeader(title: context.l10n.lkTitle, boxed: true),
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
