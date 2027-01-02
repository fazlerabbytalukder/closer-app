import 'dart:math' as math;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Clean, flat page backdrop behind the main tabs (pale primary-50 in light
/// mode, deep navy in dark), as in the design system's screens.
class SoftBackground extends StatelessWidget {
  const SoftBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(color: context.cs.surface, child: child);
  }
}

/// Home header (Figma "home screen"): solid violet with rounded bottom
/// corners, a pink glow behind the mascots and the outlined name pattern.
class HeroBackdrop extends StatelessWidget {
  const HeroBackdrop({super.key, this.radius = 40});

  final double radius;

  @override
  Widget build(BuildContext context) {
    return StatusBarIcons.onDark(
      child: CustomPaint(
        painter: ClockFade.headerMeter(context),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(radius)),
          child: const ColoredBox(
            color: Brand.royal,
            child: Stack(
              children: [
                Positioned.fill(child: DuosyPattern(color: Color(0x29FFFFFF))),
                PositionedDirectional(
                  end: -140,
                  top: -20,
                  width: 440,
                  height: 440,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(colors: [Color(0xBFFF9AD5), Color(0x00FF9AD5)], stops: [0, 0.66]),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Rows of outlined "Duosy" words tilted 10° — the brand pattern behind the
/// splash, onboarding and the home header.
class DuosyPattern extends StatelessWidget {
  const DuosyPattern({required this.color, super.key, this.fontSize = 66});

  final Color color;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = color;
    final style = TextStyle(
      fontFamily: AppTheme.displayFamily,
      fontVariations: AppTheme.displayVariations,
      fontWeight: FontWeight.w600,
      fontSize: fontSize,
      height: 1.7,
      foreground: stroke,
    );
    return IgnorePointer(
      child: ClipRect(
        child: OverflowBox(
          maxWidth: 1400,
          maxHeight: 1600,
          child: Transform.rotate(
            angle: -10 * math.pi / 180,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < 12; i++)
                  Transform.translate(
                    offset: Offset(i.isEven ? 0 : -100, 0),
                    child: Text(
                      'Duosy Duosy Duosy Duosy Duosy',
                      maxLines: 1,
                      softWrap: false,
                      // A pattern, not something to read: big text leaves it be.
                      textScaler: TextScaler.noScaling,
                      style: style,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Soft violet lift under white cards (Figma: #6A3DF0 @ 28%, blurred).
const softCardShadow = [BoxShadow(color: Color(0x2E6A3DF0), blurRadius: 26, offset: Offset(0, 14), spreadRadius: -10)];

/// Frosted pill (header icon groups, small tags) — reads well on top of the
/// gradient hero.
class GlassPill extends StatelessWidget {
  const GlassPill({
    required this.child,
    super.key,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: dark ? Colors.white.withValues(alpha: 0.12) : Colors.white.withValues(alpha: 0.92),
      shape: StadiumBorder(
        side: BorderSide(color: Colors.white.withValues(alpha: dark ? 0.14 : 0.6)),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Little speech bubble ("Let's start small!").
class SpeechBubble extends StatelessWidget {
  const SpeechBubble(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: const BorderRadiusDirectional.only(
          topStart: Radius.circular(14),
          topEnd: Radius.circular(14),
          bottomStart: Radius.circular(14),
          bottomEnd: Radius.circular(4),
        ),
        boxShadow: Shadows.soft,
      ),
      child: Text(text, style: context.tt.labelSmall?.copyWith(color: Brand.royal)),
    );
  }
}

/// Row of rounded segments; [done] of [total] filled, the next one shows a
/// "current" dot like a slider knob.
class SegmentedProgress extends StatelessWidget {
  const SegmentedProgress({
    required this.done,
    required this.total,
    super.key,
    this.fill = const Color(0xFFFF9A4D),
    this.track = const Color(0x40FFFFFF),
    this.height = 12,
  });

  final int done;
  final int total;
  final Color fill;
  final Color track;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.uiOf(context.l10n.digits(done), context.l10n.digits(total)),
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: 5),
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                height: height,
                decoration: BoxDecoration(color: i < done ? fill : track, borderRadius: BorderRadius.circular(height)),
                alignment: AlignmentDirectional.centerEnd,
                padding: const EdgeInsets.all(2),
                child: i == done - 1
                    ? Container(
                        width: height - 4,
                        height: height - 4,
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      )
                    : null,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Round check used in ritual lists.
class CheckDot extends StatelessWidget {
  const CheckDot({required this.done, super.key, this.size = 20});

  final bool done;
  final double size;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? Brand.purple : Colors.transparent,
        border: done ? null : Border.all(color: Brand.blue100, width: 1.6),
      ),
      child: done ? AppIcon(AppIcons.check, color: Colors.white, size: size * 0.66) : null,
    );
  }
}

/// List row (Figma "Today's rituals"): tinted icon tile, title + subtitle,
/// trailing check (or custom).
class RitualTile extends StatelessWidget {
  const RitualTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    super.key,
    this.done = false,
    this.onTap,
    this.tint,
    this.trailing,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool done;
  final VoidCallback? onTap;
  final Color? tint;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(24);
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: radius, boxShadow: dark ? null : softCardShadow),
      child: Material(
        color: context.cc.card,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 15, 12),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: dark ? iconColor.withValues(alpha: 0.18) : (tint ?? context.cs.surfaceContainer),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: AppIcon(icon, size: 22, color: inkOn(context, iconColor), twoTone: true),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: context.tt.titleSmall?.copyWith(
                          fontSize: 15.5,
                          decoration: done ? TextDecoration.lineThrough : null,
                          decorationColor: context.cc.muted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, fontSize: 13.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                trailing ?? CheckDot(done: done),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// White stat tile on the header edge (Figma: 110 × 143, round icon badge,
/// label, big Fredoka value, unit).
class StatTile extends StatelessWidget {
  const StatTile({
    required this.icon,
    required this.iconColor,
    required this.tint,
    required this.label,
    required this.value,
    required this.unit,
    super.key,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color tint;
  final String label;
  final String value;
  final String unit;
  final VoidCallback? onTap;

  /// One line that shrinks to fit when the phone's text is big, rather than
  /// being cut ("of 8 g…"). Only a really long one (an event's name) is.
  /// The line stays as tall as the ones that fit, so the tiles match.
  Widget _line(BuildContext context, String text, TextStyle? style, {bool truncate = true}) => Stack(
    alignment: Alignment.center,
    children: [
      ExcludeSemantics(
        child: Opacity(opacity: 0, child: Text(' ', style: style)),
      ),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: truncate ? 112 * context.textGrowth : double.infinity),
          child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
        ),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(28);
    return Container(
      decoration: BoxDecoration(borderRadius: radius, boxShadow: dark ? null : softCardShadow),
      child: Material(
        color: context.cc.card,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 14, 8, 14),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dark ? iconColor.withValues(alpha: 0.18) : tint,
                  ),
                  child: AppIcon(icon, size: 21, color: inkOn(context, iconColor), twoTone: true),
                ),
                const SizedBox(height: 8),
                _line(context, label, context.tt.labelMedium?.copyWith(color: context.cc.muted), truncate: false),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(value, style: context.tt.headlineMedium?.copyWith(height: 1.15)),
                ),
                _line(
                  context,
                  unit,
                  context.tt.bodyMedium?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Large title row for the main tabs ("My Habits Tracker" style).
class SoftHeader extends StatelessWidget {
  const SoftHeader(this.title, {super.key, this.subtitle, this.actions = const []});

  final String title;
  final String? subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(Space.l, Space.m, Space.m, Space.m),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.tt.headlineSmall),
                if (subtitle != null) Text(subtitle!, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
              ],
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}

/// Violet header for pushed pages (Figma "relationship", "mood and status",
/// "widgets" screens): frosted back button and white title on the brand
/// backdrop. An optional [child] card overlaps the rounded bottom edge.
///
/// Use it as the first item of a scroll view in a Scaffold without an
/// AppBar, inside a [ClockFade]; it pads for the status bar itself.
class VioletPageHeader extends StatelessWidget {
  const VioletPageHeader({
    required this.title,
    super.key,
    this.child,
    this.backdropHeight = 104,
    this.actions = const [],
    this.leadingIcon = AppIcons.arrowBack,
    this.leadingTooltip,
    this.showLeading = true,
  });

  final String title;
  final Widget? child;

  /// False on a page that is a dock tab: nothing to go back to.
  final bool showLeading;

  /// The round button before the title: back arrow by default, or a close ✕.
  final IconData leadingIcon;
  final String? leadingTooltip;

  /// Extra buttons at the end of the title row (e.g. Delete).
  final List<Widget> actions;

  /// Height of the violet area below the status bar.
  final double backdropHeight;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: top + backdropHeight),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(left: 0, right: 0, top: 0, height: top + backdropHeight, child: const HeroBackdrop(radius: 32)),
          Padding(
            padding: EdgeInsets.fromLTRB(20, top + 14, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    if (showLeading) ...[
                      Tooltip(
                        message: leadingTooltip ?? MaterialLocalizations.of(context).backButtonTooltip,
                        child: Material(
                          color: Colors.white.withValues(alpha: 0.22),
                          shape: CircleBorder(side: BorderSide(color: Colors.white.withValues(alpha: 0.45))),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => Navigator.of(context).maybePop(),
                            child: SizedBox(
                              width: 40,
                              height: 40,
                              child: AppIcon(leadingIcon, color: Colors.white, size: 20),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: FitText(
                        title,
                        style: context.tt.headlineSmall?.copyWith(color: Colors.white, fontSize: 26),
                      ),
                    ),
                    ...actions,
                  ],
                ),
                if (child != null) ...[const SizedBox(height: 20), child!],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Frosted round icon button for the violet header (Figma: the packs and
/// history buttons on "Everyday").
class HeaderIconButton extends StatelessWidget {
  const HeaderIconButton({required this.icon, required this.tooltip, required this.onTap, super.key});

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 8),
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: Colors.white.withValues(alpha: 0.22),
          shape: CircleBorder(side: BorderSide(color: Colors.white.withValues(alpha: 0.45))),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(width: 40, height: 40, child: AppIcon(icon, color: Colors.white, size: 20)),
          ),
        ),
      ),
    );
  }
}

/// The two mascots with "Hey~" peeking up from the bottom edge of the screen
/// (Figma "question packs", "from sam", "open letter"). Place it last in a
/// page Column; it sits flush on the bottom and is cut off below.
class PeekingMascots extends StatelessWidget {
  const PeekingMascots({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ClipRect(
        child: OverflowBox(
          alignment: Alignment.topCenter,
          maxHeight: 188,
          // The full pair (630 x 696, nothing cropped), so 170 wide is 188
          // tall. The header art is cut on its right edge.
          child: Image.asset('assets/onboarding/ob3_mascots.png', width: 170, height: 188),
        ),
      ),
    );
  }
}

/// One line of text that gets smaller when there isn't room for it (big
/// phone text, a long name) before it's ever cut.
class FitText extends StatelessWidget {
  const FitText(this.text, {super.key, this.style, this.alignment = AlignmentDirectional.centerStart});

  final String text;
  final TextStyle? style;
  final AlignmentGeometry alignment;

  /// Longer than this (at the normal text size), the end is cut: it would
  /// get too small to read.
  static const _longest = 440.0;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: alignment,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: _longest * context.textGrowth),
      child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
    ),
  );
}

/// Ideas to tap, in one row that scrolls sideways: wrapped over many lines
/// they'd push the field they're for off a small screen. In a list with
/// [inset] at its sides; the row runs on to the screen's edges.
class IdeaRow extends StatelessWidget {
  const IdeaRow({required this.children, super.key, this.inset = 20});

  final List<Widget> children;
  final double inset;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (final (i, child) in children.indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            // The next idea peeks out, so it's clear there are more.
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: box.maxWidth - inset),
              child: child,
            ),
          ],
        ],
      ),
    ),
  );
}

/// Light page header (Figma "your plant screen"): white round back button,
/// large dark title and optional white round action buttons, on the page
/// background. Pads for the status bar itself.
class PlainPageHeader extends StatelessWidget {
  const PlainPageHeader({
    required this.title,
    super.key,
    this.actions = const [],
    this.boxed = false,
    this.titleSize = 26,
    this.titleIcon,
  });

  final String title;
  final List<Widget> actions;

  /// Small tinted tile shown before the title (Figma "secret note screen").
  final Widget? titleIcon;

  /// Title font size (long titles use a smaller one, as in the Figma).
  final double titleSize;

  /// White pill bar holding a small lavender back button and the title
  /// (Figma "letters countdown screen").
  final bool boxed;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    if (boxed) {
      final dark = Theme.of(context).brightness == Brightness.dark;
      return Padding(
        padding: EdgeInsets.fromLTRB(20, top + 12, 20, 8),
        child: Container(
          height: 56,
          padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 12, 8),
          decoration: BoxDecoration(
            color: context.cc.card,
            borderRadius: BorderRadius.circular(999),
            boxShadow: dark ? null : softCardShadow,
          ),
          child: Row(
            children: [
              Tooltip(
                message: MaterialLocalizations.of(context).backButtonTooltip,
                child: Material(
                  color: SoftTone.violet.fill(context),
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => Navigator.of(context).maybePop(),
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: AppIcon(AppIcons.arrowBack, size: 20, color: context.cs.primary),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: FitText(title, style: context.tt.headlineSmall?.copyWith(fontSize: 21))),
              ...actions,
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: EdgeInsets.fromLTRB(20, top + 12, 20, 8),
      child: Row(
        children: [
          CircleIconButton(
            icon: AppIcons.arrowBack,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onTap: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 12),
          if (titleIcon != null) ...[titleIcon!, const SizedBox(width: 10)],
          Expanded(
            child: FitText(title, style: context.tt.headlineSmall?.copyWith(fontSize: titleSize)),
          ),
          ...actions,
        ],
      ),
    );
  }
}

/// White round button with a violet icon and a soft shadow.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({required this.icon, required this.tooltip, required this.onTap, super.key});

  final IconData icon;
  final String tooltip;

  /// Null shows the button faded and ignores taps.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Tooltip(
      message: tooltip,
      child: Opacity(
        opacity: onTap == null ? 0.5 : 1,
        child: DecoratedBox(
          decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: dark ? null : softCardShadow),
          child: Material(
            color: context.cc.card,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: SizedBox(width: 44, height: 44, child: AppIcon(icon, size: 22, color: context.cs.primary)),
            ),
          ),
        ),
      ),
    );
  }
}

/// Coloured tint + icon pairs used for icon tiles and soft cards across the
/// Figma screens (violet, blue, pink, mint, yellow).
enum SoftTone {
  violet(Color(0xFFEFE9FF), Color(0xFF6A3DF0)),
  blue(Color(0xFFE3E6FF), Color(0xFF2F3BD6)),
  pink(Color(0xFFFFE3F0), Color(0xFFC2185B)),
  mint(Color(0xFFDDFBF4), Color(0xFF0F8F80)),
  yellow(Color(0xFFFFF1CC), Color(0xFF8A5A00)),
  red(Color(0xFFFFE4E6), Color(0xFFE11D48));

  SoftTone(this.background, this.icon);

  final Color background;
  final Color icon;

  /// Card fill for this tone. In dark mode a dim tint of [icon] laid over the
  /// dark card colour: solid, so a header or photo behind it can't show
  /// through (a see-through fill let the violet header bleed into cards).
  Color fill(BuildContext context) => Theme.of(context).brightness == Brightness.dark
      ? Color.alphaBlend(icon.withValues(alpha: 0.18), context.cc.card)
      : background;

  /// Icon and text colour for this tone: [icon] in light mode, a lighter
  /// shade in dark mode, where the deep [icon] colours sink into the dark
  /// fills. [icon] itself stays for fills and outlines (white on top).
  Color ink(BuildContext context) => inkOn(context, icon);
}

/// [color] as an icon or text colour: unchanged in light mode, lightened in
/// dark mode, where the app's deep accent colours sink into dark tiles.
Color inkOn(BuildContext context, Color color) =>
    Theme.of(context).brightness == Brightness.dark ? Color.lerp(color, Colors.white, 0.45)! : color;

/// Small rounded-square tile with an outline icon (white by default).
class IconTile extends StatelessWidget {
  const IconTile({required this.icon, required this.tone, super.key, this.size = 40, this.filled = false});

  final IconData icon;
  final SoftTone tone;
  final double size;

  /// Tinted fill instead of white.
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: filled ? tone.fill(context) : context.cc.card,
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: AppIcon(icon, size: size * 0.5, color: tone.ink(context), twoTone: true),
    );
  }
}

/// Section title used on the redesigned pages ("Relationship type", "Status").
class PageSectionTitle extends StatelessWidget {
  const PageSectionTitle(this.title, {super.key, this.top = 24});

  final String title;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: top, bottom: 10),
      child: Text(title, style: context.tt.titleLarge?.copyWith(fontSize: 19)),
    );
  }
}

/// Filled white text field with a rounded outline (Figma inputs), with the
/// character count shown inside on the right.
InputDecoration softFieldDecoration(
  BuildContext context, {
  required String hint,
  int? max,
  int length = 0,
  Widget? clear,
}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: context.cs.outlineVariant.withValues(alpha: 0.6)),
  );
  return InputDecoration(
    hintText: hint,
    hintMaxLines: 3,
    filled: true,
    fillColor: context.cc.card,
    counterText: '',
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: border,
    enabledBorder: border,
    focusedBorder: border.copyWith(borderSide: BorderSide(color: context.cs.primary, width: 1.6)),
    suffixIcon:
        clear ??
        (max == null
            ? null
            : Padding(
                padding: const EdgeInsetsDirectional.only(end: 14),
                child: Text(
                  '${context.l10n.digits(length)}/${context.l10n.digits(max)}',
                  style: context.tt.labelSmall?.copyWith(color: context.cc.muted),
                ),
              )),
    // No minHeight for the count: a taller box pins its text to the top.
    suffixIconConstraints: BoxConstraints(minHeight: clear == null ? 0 : 24, minWidth: 24),
  );
}

/// Solid violet pill button from the Figma screens ("Share with Sam",
/// "+ Add"): no sheen, bold white label, optional soft violet glow.
class PillButton extends StatelessWidget {
  const PillButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.height = 56,
    this.glow = true,
    this.loading = false,
    this.color = Brand.royal,
    this.foreground = Colors.white,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;
  final bool glow;

  /// Shows a spinner and ignores taps.
  final bool loading;

  /// Fill when enabled (violet by default; deep pink on love screens).
  final Color color;

  /// Text and icon colour when enabled (violet on the lavender variant).
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final small = height < 44;
    final enabled = onPressed != null && !loading;
    // Figma disabled state: pale lavender pill with muted violet text.
    final fg = enabled || loading ? foreground : (dark ? Colors.white.withValues(alpha: 0.5) : const Color(0xFF8C7BD6));
    final bg = enabled || loading ? color : (dark ? Brand.royal.withValues(alpha: 0.3) : const Color(0xFFDCD3FB));
    final style = (small ? context.tt.labelLarge : context.tt.titleMedium)?.copyWith(
      fontWeight: FontWeight.w600,
      color: fg,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: !glow || dark || !enabled
            ? null
            : [
                BoxShadow(
                  color: color.withValues(alpha: 0.35),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                  spreadRadius: -6,
                ),
              ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: Material(
          color: bg,
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            child: Center(
              child: loading
                  ? AppLoader(size: small ? 24 : 30, color: fg)
                  : Padding(
                      // Keeps a long label off the round ends.
                      padding: EdgeInsets.symmetric(horizontal: small ? 8 : 14),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null) ...[
                            AppIcon(icon, size: small ? 18 : 20, color: fg),
                            const SizedBox(width: 6),
                          ],
                          Flexible(child: FitText(label, style: style)),
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Title block for bottom sheets and dialogs in the Figma style: a tinted
/// icon tile, a bold title and a muted line under it.
class SoftSheetHeader extends StatelessWidget {
  const SoftSheetHeader({
    required this.icon,
    required this.title,
    super.key,
    this.subtitle,
    this.tone = SoftTone.violet,
    this.centered = false,
  });

  final Widget icon;
  final String title;
  final String? subtitle;
  final SoftTone tone;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    // Sheets carry the brand gradient; an emoji needs a pale ground.
    final badge = !centered && icon is! Text;
    final tile = Container(
      width: centered ? 60 : 38,
      height: centered ? 60 : 38,
      decoration: BoxDecoration(
        color: badge ? null : tone.fill(context),
        gradient: badge ? _chosenGradient : null,
        borderRadius: BorderRadius.circular(centered ? 20 : 13),
      ),
      alignment: Alignment.center,
      child: IconTheme.merge(
        data: IconThemeData(color: badge ? Colors.white : tone.ink(context), size: centered ? 28 : 19),
        child: icon,
      ),
    );
    final texts = Column(
      crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: context.tt.titleLarge?.copyWith(fontSize: centered ? 22 : 18, height: 1.15),
        ),
        if (subtitle != null) ...[
          SizedBox(height: centered ? 4 : 2),
          Text(
            subtitle!,
            textAlign: centered ? TextAlign.center : TextAlign.start,
            style: (centered ? context.tt.bodyMedium : context.tt.bodySmall)?.copyWith(
              color: context.cc.muted,
              height: centered ? 1.35 : 1.3,
            ),
          ),
        ],
      ],
    );
    if (centered) {
      return Column(mainAxisSize: MainAxisSize.min, children: [tile, const SizedBox(height: 14), texts]);
    }
    return Row(
      children: [
        tile,
        const SizedBox(width: 12),
        Expanded(child: texts),
      ],
    );
  }
}

/// What is chosen in a sheet is filled with this.
const _chosenGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Brand.royalLight, Brand.royal],
);

/// A choice's ground: pale lavender with no line around it, or the brand
/// gradient with a soft glow when chosen.
class ChoiceSurface extends StatelessWidget {
  const ChoiceSurface({required this.onTap, required this.child, super.key, this.selected = false, this.label});

  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  /// Read out in place of the words inside.
  final String? label;

  static const _radius = 18.0;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: label != null,
      onTap: label == null ? null : onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? null : choiceGround(context),
          gradient: selected ? _chosenGradient : null,
          borderRadius: BorderRadius.circular(_radius),
          boxShadow: dark || !selected
              ? null
              : [BoxShadow(color: Brand.royal.withValues(alpha: 0.28), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(borderRadius: BorderRadius.circular(_radius), onTap: onTap, child: child),
        ),
      ),
    );
  }
}

/// Pale lavender behind the choices in a sheet.
Color choiceGround(BuildContext context) =>
    Color.alphaBlend(SoftTone.violet.fill(context).withValues(alpha: 0.62), context.cc.card);

/// One short choice in a [SoftPickGrid]: an icon or a big number over a word.
class SoftPick {
  const SoftPick({required this.label, required this.onTap, this.icon, this.number, this.selected = false, this.spoken})
    : assert((icon == null) != (number == null), 'an icon or a number');

  final IconData? icon;
  final String? number;
  final String label;

  /// The whole choice in words, when number and label don't read well.
  final String? spoken;
  final bool selected;
  final VoidCallback onTap;
}

/// Short choices side by side, [columns] to a row (one fewer with big text):
/// a whole set fits in the height of two or three list rows.
class SoftPickGrid extends StatelessWidget {
  const SoftPickGrid({required this.picks, super.key, this.columns = 3});

  final List<SoftPick> picks;
  final int columns;

  @override
  Widget build(BuildContext context) {
    final n = columns > 2 && context.textGrowth > 1.2 ? columns - 1 : columns;
    return Column(
      children: [
        for (var row = 0; row < picks.length; row += n) ...[
          if (row > 0) const SizedBox(height: 8),
          Row(
            children: [
              for (final (i, p) in picks.skip(row).take(n).indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: _PickTile(p)),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _PickTile extends StatelessWidget {
  const _PickTile(this.pick);

  final SoftPick pick;

  @override
  Widget build(BuildContext context) {
    final on = pick.selected;
    final grow = context.textGrowth;
    return ChoiceSurface(
      selected: on,
      onTap: pick.onTap,
      label: pick.spoken ?? [?pick.number, pick.label].join(' '),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 9),
        child: Column(
          children: [
            SizedBox(
              height: 26 * grow,
              child: Center(
                child: pick.icon != null
                    ? AppIcon(pick.icon, size: 21, color: on ? Colors.white : context.cs.primary, twoTone: true)
                    : FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          pick.number!,
                          style: context.tt.titleLarge?.copyWith(
                            fontSize: 20,
                            height: 1.2,
                            color: on ? Colors.white : context.cs.onSurface,
                          ),
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 2),
            // The same height for all, also where the words had to shrink.
            SizedBox(
              height: 17 * grow,
              child: FitText(
                pick.label,
                alignment: Alignment.center,
                style: context.tt.labelMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: on ? Colors.white : context.cc.muted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A choice in a sheet that needs a line of its own: a slim row with a round
/// icon, bold title and optional muted line. For short ones, [SoftPickGrid].
class SoftOptionTile extends StatelessWidget {
  const SoftOptionTile({
    required this.icon,
    required this.title,
    required this.onTap,
    super.key,
    this.subtitle,
    this.tone = SoftTone.violet,
    this.selected = false,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final SoftTone tone;
  final bool selected;
  final bool destructive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = destructive ? SoftTone.red : tone;
    return ChoiceSurface(
      selected: selected,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(9, 8, 14, 8),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: selected ? Colors.white.withValues(alpha: 0.2) : context.cc.card,
                shape: BoxShape.circle,
              ),
              child: AppIcon(icon, size: 18, color: selected ? Colors.white : t.ink(context), twoTone: true),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.tt.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : (destructive ? t.ink(context) : null),
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: context.tt.bodySmall?.copyWith(
                        color: selected ? Colors.white.withValues(alpha: 0.88) : context.cc.muted,
                        height: 1.25,
                      ),
                    ),
                ],
              ),
            ),
            if (selected) ...[const SizedBox(width: 8), const AppIcon(AppIcons.check, size: 18, color: Colors.white)],
          ],
        ),
      ),
    );
  }
}

/// The shell of every bottom sheet: a card that floats just off the edges,
/// with a slim drag handle (Material's own takes 48px), only as tall as
/// what's in it. Lifted above the keyboard when a field in it has focus.
/// Shown over the whole app: opened from a tab, it covers the dock too.
Future<T?> showAppSheet<T>(BuildContext context, {required WidgetBuilder builder, double? maxHeight}) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: false,
    backgroundColor: Colors.transparent,
    elevation: 0,
    builder: (ctx) {
      final keyboard = MediaQuery.viewInsetsOf(ctx).bottom;
      final bar = MediaQuery.paddingOf(ctx).bottom;
      return Padding(
        padding: EdgeInsets.fromLTRB(10, 0, 10, keyboard > 0 ? keyboard + 8 : (bar > 10 ? bar : 10)),
        child: MediaQuery.removePadding(
          context: ctx,
          removeBottom: true,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight ?? MediaQuery.sizeOf(ctx).height * 0.85),
            child: Material(
              color: ctx.cc.card,
              borderRadius: BorderRadius.circular(30),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 32,
                    height: 4,
                    margin: const EdgeInsets.only(top: 8, bottom: 12),
                    decoration: BoxDecoration(
                      color: Theme.of(ctx).bottomSheetTheme.dragHandleColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Flexible(child: Builder(builder: builder)),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

/// [showAppSheet] with a [header] over [children], 8px apart.
Future<T?> showSoftSheet<T>(BuildContext context, {required Widget header, required List<Widget> children}) {
  return showAppSheet<T>(
    context,
    builder: (_) => SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            const SizedBox(height: 14),
            for (final (i, c) in children.indexed) ...[if (i > 0) const SizedBox(height: 8), c],
          ],
        ),
      ),
    ),
  );
}

/// Centered dialog in the Figma style: icon tile, title, body, a violet
/// pill for the main action and a quiet text button under it.
Future<bool?> showSoftDialog(
  BuildContext context, {
  required Widget icon,
  required String title,
  required String body,
  required String ok,
  String? cancel,
  SoftTone tone = SoftTone.violet,
  bool destructive = false,
}) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 26, 22, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Scrolls on a small phone with big text; the buttons stay.
            Flexible(
              child: SingleChildScrollView(
                child: SoftSheetHeader(icon: icon, title: title, subtitle: body, tone: tone, centered: true),
              ),
            ),
            const SizedBox(height: 22),
            PillButton(
              label: ok,
              height: 52,
              color: destructive ? SoftTone.red.icon : Brand.royal,
              onPressed: () => Navigator.pop(ctx, true),
            ),
            const SizedBox(height: 6),
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(cancel ?? ctx.l10n.uiNotNow, style: ctx.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Compact switch from the Figma screens: a 40 × 24 lavender track (violet
/// when on) with a large white knob and a soft shadow.
class SoftSwitch extends StatelessWidget {
  const SoftSwitch({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool>? onChanged;

  static const _width = 40.0;
  static const _height = 24.0;
  static const _knob = 20.0;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final enabled = onChanged != null;
    final track = value ? Brand.royal : (dark ? context.cs.surfaceContainerHigh : const Color(0xFFE4DDFB));
    return Semantics(
      toggled: value,
      enabled: enabled,
      child: GestureDetector(
        onTap: enabled ? () => onChanged!(!value) : null,
        // A bigger tap target than the drawn switch.
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Opacity(
            opacity: enabled ? 1 : 0.5,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              width: _width,
              height: _height,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: track,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: value ? Colors.transparent : (dark ? Colors.transparent : const Color(0xFFD2C7F7)),
                ),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                alignment: value ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
                child: Container(
                  width: _knob - 2,
                  height: _knob - 2,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Color(0x332A1A6E), blurRadius: 4, offset: Offset(0, 1))],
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

/// Transparent, roomy app bar for the main tabs.
PreferredSizeWidget softAppBar(BuildContext context, String title, {List<Widget>? actions}) {
  return AppBar(
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    toolbarHeight: 68,
    titleSpacing: Space.l,
    title: Text(title, style: context.tt.headlineSmall),
    actions: actions,
  );
}

/// Floating bottom-right pill ("+ New question", "Add a task"): 54 tall,
/// icon and bold label, violet (or pink) with a soft glow.
class SoftFab extends StatelessWidget {
  const SoftFab({required this.icon, required this.label, required this.onTap, super.key, this.color = Brand.royal});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: dark
            ? null
            : [
                BoxShadow(
                  color: color.withValues(alpha: 0.5),
                  blurRadius: 28,
                  offset: const Offset(0, 14),
                  spreadRadius: -10,
                ),
              ],
      ),
      child: Material(
        color: color,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 54,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 22, 0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(icon, size: 20, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(label, style: context.tt.labelLarge?.copyWith(fontSize: 15, color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A page with the white pill header over [body] (loading and "not found"
/// states, simple pages).
class HeaderPage extends StatelessWidget {
  const HeaderPage({required this.body, super.key, this.title = ''});

  final String title;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PlainPageHeader(title: title, boxed: true),
          Expanded(child: body),
        ],
      ),
    );
  }
}

/// The ✕ at the end of a card that can be put away. It fills the card's end,
/// so it's easy to hit without opening the card.
class CardCloseButton extends StatelessWidget {
  const CardCloseButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: context.l10n.uiHide,
    child: InkResponse(
      onTap: onTap,
      radius: 24,
      child: SizedBox(
        width: 44,
        height: 48,
        child: Center(child: AppIcon(AppIcons.close, size: 20, color: context.cc.muted)),
      ),
    ),
  );
}
