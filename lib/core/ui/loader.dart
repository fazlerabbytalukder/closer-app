import 'dart:math' as math;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Duosy's loading mark: two dots, violet and pink, circling each other,
/// the one in front a little bigger. Used wherever something is busy
/// (buttons, a list loading more, a photo on its way) instead of the
/// stock spinner. Whole pages loading use the skeletons (skeleton.dart).
class AppLoader extends StatefulWidget {
  const AppLoader({this.size = 28, this.color, super.key});

  /// Small, for buttons and rows.
  const AppLoader.small({this.color, super.key}) : size = 18;

  /// Width of the mark; it is half as tall.
  final double size;

  /// One colour for both dots (the second softer): on a filled button or a
  /// photo. Null: the brand violet and pink.
  final Color? color;

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader> with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reduce motion: a still mark (it still says "busy" with its label).
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _spin
        ..stop()
        ..value = 0.25;
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final one = widget.color ?? (dark ? Brand.blue300 : Brand.royal);
    final two = widget.color?.withValues(alpha: 0.55) ?? Brand.pink;
    return Semantics(
      label: context.l10n.uiLoading,
      child: SizedBox(
        width: widget.size,
        height: widget.size * 0.5,
        child: RepaintBoundary(child: CustomPaint(painter: _DuoPainter(_spin, one, two))),
      ),
    );
  }
}

class _DuoPainter extends CustomPainter {
  _DuoPainter(this.t, this.one, this.two) : super(repaint: t);

  final Animation<double> t;
  final Color one;
  final Color two;

  @override
  void paint(Canvas canvas, Size size) {
    final a = Curves.easeInOut.transform(t.value) * 2 * math.pi;
    final r = size.height * 0.32;
    final reach = size.width / 2 - r;
    final c = size.center(Offset.zero);
    // Each dot swings across; depth (sin) makes the front one bigger.
    Offset at(double angle) => c + Offset(math.cos(angle) * reach, 0);
    double scale(double angle) => 0.78 + 0.22 * math.sin(angle);
    final dots = [(a, one), (a + math.pi, two)]
      // The one behind is painted first.
      ..sort((x, y) => math.sin(x.$1).compareTo(math.sin(y.$1)));
    for (final (angle, color) in dots) {
      canvas.drawCircle(at(angle), r * scale(angle), Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_DuoPainter old) => old.one != one || old.two != two;
}

/// [AppLoader] centred, with an optional line under it ("Getting your code…").
class LoadingBlock extends StatelessWidget {
  const LoadingBlock({this.label, this.color, this.padding = const EdgeInsets.symmetric(vertical: 24), super.key});

  final String? label;
  final Color? color;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Padding(
    padding: padding,
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppLoader(size: 40, color: color),
          if (label != null) ...[
            const SizedBox(height: 12),
            Text(
              label!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
