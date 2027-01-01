import 'dart:async';

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/app_lock.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Asks for a 4-digit PIN with its own number keys (no phone keyboard, so
/// nothing learns the digits). [onPin] says what's wrong with it, or null.
class PinPad extends StatefulWidget {
  const PinPad({required this.title, required this.onPin, this.subtitle, this.footer, this.onBiometrics, super.key});

  final String title;
  final String? subtitle;
  final Future<String?> Function(String pin) onPin;

  /// Under the keys ("Forgot PIN?").
  final Widget? footer;

  /// Shows a key that brings the fingerprint prompt back.
  final VoidCallback? onBiometrics;

  @override
  State<PinPad> createState() => _PinPadState();
}

class _PinPadState extends State<PinPad> {
  String _pin = '';
  String? _error;
  bool _checking = false;

  Future<void> _add(String digit) async {
    if (_checking || _pin.length >= AppLock.pinLength) return;
    unawaited(HapticFeedback.selectionClick());
    setState(() {
      _pin += digit;
      _error = null;
    });
    if (_pin.length < AppLock.pinLength) return;
    _checking = true;
    // The last dot shows before the answer.
    await Future<void>.delayed(const Duration(milliseconds: 120));
    final error = await widget.onPin(_pin);
    _checking = false;
    if (!mounted) return;
    if (error != null) unawaited(HapticFeedback.heavyImpact());
    setState(() {
      _pin = '';
      _error = error;
    });
  }

  void _erase() {
    if (_checking || _pin.isEmpty) return;
    unawaited(HapticFeedback.selectionClick());
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final error = _error;
    Widget digit(String d) => _Key(
      label: d,
      onTap: () => _add(d),
      child: Text(d, textScaler: TextScaler.noScaling, style: context.tt.headlineSmall?.copyWith(fontSize: 26)),
    );
    return Column(
      children: [
        // Big text shrinks rather than pushing the keys off a small phone.
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: 300,
              child: Column(
                children: [
                  Image.asset('assets/together/streak_mascot.png', width: 84, height: 92),
                  const SizedBox(height: 16),
                  Text(widget.title, textAlign: TextAlign.center, style: context.tt.headlineSmall),
                  const SizedBox(height: 6),
                  Text(
                    error ?? widget.subtitle ?? '',
                    textAlign: TextAlign.center,
                    style: context.tt.bodyMedium?.copyWith(color: error != null ? context.cs.error : context.cc.muted),
                  ),
                  const SizedBox(height: 20),
                  Semantics(
                    label: context.l10n.lkTyped(
                      context.l10n.digits(_pin.length),
                      context.l10n.digits(AppLock.pinLength),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 0; i < AppLock.pinLength; i++)
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 120),
                            margin: const EdgeInsets.symmetric(horizontal: 9),
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: i < _pin.length ? Brand.purple : Colors.transparent,
                              border: Border.all(color: error != null ? context.cs.error : Brand.purple, width: 2),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        for (final row in const ['123', '456', '789'])
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [for (final d in row.split('')) digit(d)]),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.onBiometrics case final again?)
              _Key(
                label: context.l10n.lkUseFinger,
                onTap: again,
                child: AppIcon(AppIcons.fingerprint, size: 28, color: SoftTone.violet.ink(context)),
              )
            else
              const _Key(),
            digit('0'),
            _Key(
              label: context.l10n.chatDelete,
              onTap: _erase,
              child: AppIcon(AppIcons.backspace, size: 24, color: context.cs.onSurface),
            ),
          ],
        ),
        SizedBox(height: 56, child: Center(child: widget.footer)),
      ],
    );
  }
}

/// A round key; an empty space without [child].
class _Key extends StatelessWidget {
  const _Key({this.label, this.onTap, this.child});

  final String? label;
  final VoidCallback? onTap;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    // Shorter phones get smaller keys.
    final size = (MediaQuery.sizeOf(context).height * 0.088).clamp(50.0, 72.0);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: SizedBox.square(
        dimension: size,
        child: child == null
            ? null
            : Semantics(
                button: true,
                label: label,
                excludeSemantics: true,
                onTap: onTap,
                child: Material(
                  color: context.cc.card,
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onTap,
                    child: Center(child: child),
                  ),
                ),
              ),
      ),
    );
  }
}

/// [Duration] as "30 seconds" / "2 minutes", for "Try again in…".
String waitText(Duration d, AppLocalizations l10n) {
  final seconds = d.inSeconds + 1;
  if (seconds <= 60) return l10n.waitSeconds(seconds);
  final minutes = (seconds / 60).ceil();
  return l10n.waitMinutes(minutes);
}
