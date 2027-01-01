import 'dart:math' as math;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:material_ui/material_ui.dart';

TextStyle get _display => TextStyle(
  fontFamily: AppTheme.displayFamily,
  fontVariations: AppTheme.displayVariations,
  fontWeight: FontWeight.w600,
);

/// Hold → Find → Drop, side by side, or under each other where the phone is
/// too narrow (or the text too big) for three columns.
class AddWidgetSteps extends StatelessWidget {
  const AddWidgetSteps({required this.title, super.key, this.drop, this.flat = false});

  final String title;

  /// What goes on the home screen, for the last step.
  final String? drop;

  /// On a card already (a sheet): a tint instead of a raised card.
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final steps = [
      (AppIcons.touchApp, SoftTone.violet, context.l10n.stepHold, context.l10n.stepHoldHint),
      (AppIcons.widgets, SoftTone.pink, context.l10n.stepFind, context.l10n.stepFindHint),
      (AppIcons.addToHomeScreen, SoftTone.mint, context.l10n.stepDrop, drop ?? context.l10n.stepDropHint),
    ];
    final text = MediaQuery.textScalerOf(context).scale(13) / 13;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      decoration: BoxDecoration(
        color: flat ? Theme.of(context).scaffoldBackgroundColor : context.cc.card,
        borderRadius: BorderRadius.circular(28),
        boxShadow: flat || Theme.of(context).brightness == Brightness.dark ? null : softCardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: context.cc.muted,
            ),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, box) {
              if (box.maxWidth / 3 < 84 * text) {
                return Column(
                  children: [
                    for (final (i, s) in steps.indexed) ...[
                      if (i > 0) const SizedBox(height: 14),
                      _StepView(n: i + 1, step: s, row: true),
                    ],
                  ],
                );
              }
              return Stack(
                children: [
                  Positioned(
                    left: box.maxWidth / 6 + 32,
                    right: box.maxWidth / 6 + 32,
                    top: _StepView.badge / 2 - 1,
                    height: 2,
                    child: CustomPaint(
                      painter: _DashPainter(
                        color: inkOn(context, Brand.blue100).withValues(alpha: 0.8),
                        gap: _StepView.badge + 16,
                      ),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final (i, s) in steps.indexed)
                        Expanded(
                          child: _StepView(n: i + 1, step: s),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Two dashed stretches with a [gap] in the middle, where the second step is.
class _DashPainter extends CustomPainter {
  const _DashPainter({required this.color, required this.gap});

  final Color color;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final y = size.height / 2;
    final stretch = (size.width - gap) / 2;
    if (stretch < 4) return;
    for (final from in [0.0, stretch + gap]) {
      for (var x = from; x <= from + stretch; x += 7) {
        canvas.drawLine(Offset(x, y), Offset(math.min(x + 2, from + stretch), y), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color || old.gap != gap;
}

class _StepView extends StatelessWidget {
  const _StepView({required this.n, required this.step, this.row = false});

  static const badge = 48.0;

  final int n;
  final (IconData, SoftTone, String, String) step;
  final bool row;

  @override
  Widget build(BuildContext context) {
    final (icon, tone, title, text) = step;
    final ink = tone.ink(context);
    final picture = SizedBox.square(
      dimension: badge,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(17)),
              child: Center(child: AppIcon(icon, size: 23, color: ink, twoTone: true)),
            ),
          ),
          PositionedDirectional(
            end: -5,
            top: -5,
            child: Container(
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: ink,
                shape: BoxShape.circle,
                border: Border.all(color: context.cc.card, width: 2),
              ),
              child: Text(
                '$n',
                textScaler: TextScaler.noScaling,
                style: _display.copyWith(fontSize: 10.5, height: 1, color: context.cc.card),
              ),
            ),
          ),
        ],
      ),
    );
    final align = row ? TextAlign.start : TextAlign.center;
    final words = Column(
      crossAxisAlignment: row ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Text(
          title,
          textAlign: align,
          style: _display.copyWith(fontSize: 16, height: 1.2, color: context.cs.onSurface),
        ),
        const SizedBox(height: 3),
        Text(
          text,
          textAlign: align,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontWeight: FontWeight.w600,
            fontSize: 13,
            height: 1.3,
            color: context.cc.muted,
          ),
        ),
      ],
    );
    return MergeSemantics(
      child: row
          ? Row(
              children: [
                picture,
                const SizedBox(width: 14),
                Expanded(child: words),
              ],
            )
          : Column(
              children: [
                picture,
                const SizedBox(height: 8),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: words),
              ],
            ),
    );
  }
}
