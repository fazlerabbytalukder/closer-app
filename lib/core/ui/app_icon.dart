import 'dart:math' as math;

import 'package:closer_app/core/ui/app_icons.dart';
import 'package:material_ui/material_ui.dart';

export 'app_icons.dart';

/// Draws a Duosy icon ([AppIcons]).
///
/// * [filled] swaps a line icon for its bold twin ("on" states).
/// * [twoTone] lays a soft tint of the bold twin behind the line icon, like
///   the Figma pack's "Two Colors" style: used inside tinted tiles.
///
/// Size and colour come from the [IconTheme] like [Icon] (so buttons can
/// tint and disable it).
class AppIcon extends StatelessWidget {
  const AppIcon(this.icon, {super.key, this.size, this.color, this.filled = false, this.twoTone = false});

  final IconData? icon;
  final double? size;
  final Color? color;
  final bool filled;
  final bool twoTone;

  /// Opacity of the two-tone back layer (stronger on dark tiles, where a
  /// faint tint disappears).
  static const backOpacity = 0.26;
  static const backOpacityDark = 0.4;

  /// [icon]'s bold twin when there is one.
  static IconData? solid(IconData? icon) => icon == null ? null : (AppIcons.boldOf[keyOf(icon)] ?? icon);

  /// [AppIcons.boldOf]'s key for [icon].
  static String keyOf(IconData icon) =>
      '${icon.fontFamily}:${icon.codePoint}${icon.fontFamilyFallback == null ? '' : 'x'}';

  @override
  Widget build(BuildContext context) {
    final glyph = filled ? solid(icon) : icon;
    Widget child = Icon(glyph, size: size, color: color);
    if (twoTone && !filled) {
      final back = solid(icon);
      if (back != icon) {
        final c = color ?? IconTheme.of(context).color ?? const Color(0xFF000000);
        final dark = Theme.of(context).brightness == Brightness.dark;
        child = Stack(
          alignment: Alignment.center,
          children: [
            Icon(back, size: size, color: c.withValues(alpha: c.a * (dark ? backOpacityDark : backOpacity))),
            child,
          ],
        );
      }
    }
    // The pack has no plain ✕: it is the plus turned a quarter-half turn.
    if (icon?.fontFamilyFallback?.first == 'rotate45') {
      child = Transform.rotate(angle: math.pi / 4, child: child);
    }
    return child;
  }
}
