import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:material_ui/material_ui.dart';

/// Floating bottom bar: four tabs, with a violet pill that glides to the
/// current one, and the Send button raised in a cradle in the middle.
class NavDock extends StatefulWidget {
  const NavDock({required this.selected, required this.onSelect, super.key});

  /// Branch index (0 home, 1 together, 2 send, 3 memories, 4 me), which is
  /// also the dock slot.
  final int selected;
  final ValueChanged<int> onSelect;

  /// The Send button's slot.
  static const sendSlot = 2;

  /// Without the phone's own bar below it.
  static const barHeight = _Dims.height;

  static const _count = 5;

  static List<_Tab> _tabs(AppLocalizations l10n) => [
    _Tab(AppIcons.home, AppIcons.homeFilled, l10n.navHome),
    _Tab(AppIcons.favorite, AppIcons.favoriteFilled, l10n.navTogether),
    _Tab(AppIcons.add, AppIcons.add, l10n.navSend, semantics: l10n.navSendHint),
    _Tab(AppIcons.image, AppIcons.imageFilled, l10n.navMemories),
    _Tab(AppIcons.person, AppIcons.personFilled, l10n.navMe),
  ];

  @override
  State<NavDock> createState() => _NavDockState();
}

class _Tab {
  const _Tab(this.icon, this.selectedIcon, this.label, {String? semantics}) : semantics = semantics ?? label;

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final String semantics;
}

/// Sizes. Everything vertical is measured from the dock's top, which is the
/// top of the Send button.
abstract final class _Dims {
  static const sendRadius = 27.0;

  /// How far the Send button stands above the bar.
  static const overhang = 17.0;
  static const barHeight = 66.0;
  static const height = overhang + barHeight;
  static const barRadius = 28.0;

  /// The cradle hugs the Send button with this gap and flares out this far
  /// at the bar's top edge.
  static const cradleRadius = sendRadius + 5.5;
  static const cradleHalfWidth = cradleRadius + 20;

  /// Small, so the tabs stay at least 48 wide on a 320-wide phone.
  static const sidePadding = 4.0;

  /// Middle slot, wide enough to keep the tabs clear of the cradle.
  static const sendWidth = 80.0;

  static const pillWidth = 50.0;
  static const pillHeight = 32.0;
  static const iconY = overhang + 25;
  static const labelY = overhang + 52;
}

class _NavDockState extends State<NavDock> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 460), value: 1);

  /// Where the current glide started (in slots, so a tap in the middle of
  /// one carries on from there) and where it goes.
  late double _from = widget.selected.toDouble();
  late int _to = widget.selected;

  double get _at => lerpDouble(_from, _to, Curves.easeInOutCubicEmphasized.transform(_c.value))!;

  @override
  void didUpdateWidget(NavDock old) {
    super.didUpdateWidget(old);
    if (widget.selected == _to) return;
    _from = _at;
    _to = widget.selected;
    if (MediaQuery.of(context).disableAnimations) {
      _c.value = 1;
    } else {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = _DockColors.of(context);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final page = context.cs.surface;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // The page fades out behind the dock instead of peeking out below it.
        Positioned.fill(
          top: -20,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [page.withValues(alpha: 0), page.withValues(alpha: 0.9), page],
                  stops: const [0, 0.5, 0.78],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(Space.m, 0, Space.m, math.max(bottomInset, Space.m)),
          child: SizedBox(
            height: _Dims.height,
            child: LayoutBuilder(
              builder: (context, box) =>
                  AnimatedBuilder(animation: _c, builder: (context, _) => _bar(box.maxWidth, colors)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _bar(double width, _DockColors colors) {
    final tabWidth = (width - 2 * _Dims.sidePadding - _Dims.sendWidth) / 4;
    double left(int slot) =>
        _Dims.sidePadding + slot * tabWidth + (slot > NavDock.sendSlot ? _Dims.sendWidth - tabWidth : 0);
    double center(int slot) => left(slot) + (slot == NavDock.sendSlot ? _Dims.sendWidth : tabWidth) / 2;

    final at = _at;
    final low = at.floor().clamp(0, NavDock._count - 1);
    final high = at.ceil().clamp(0, NavDock._count - 1);
    final x = lerpDouble(center(low), center(high), at - low)!;

    // How much each slot is "on": it lights up as the pill slides under it.
    double on(int slot) => (1 - (at - slot).abs()).clamp(0.0, 1.0);

    // Stretches while it moves, and slips in under the Send button.
    final stretch = math.sin(math.pi * _c.value) * math.min(1, (_to - _from).abs()) * 16;
    final pillWidth = math.min(_Dims.pillWidth, tabWidth - 6) + stretch;
    final pillOpacity = 1 - on(NavDock.sendSlot);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(child: CustomPaint(painter: _BarPainter(colors))),
        PositionedDirectional(
          start: x - pillWidth / 2,
          top: _Dims.iconY - _Dims.pillHeight / 2,
          width: pillWidth,
          height: _Dims.pillHeight,
          child: Opacity(
            opacity: pillOpacity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(_Dims.pillHeight / 2),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Brand.royalLight, Brand.royal],
                ),
                boxShadow: [BoxShadow(color: colors.pillGlow, blurRadius: 10, offset: const Offset(0, 4))],
              ),
            ),
          ),
        ),
        for (var slot = 0; slot < NavDock._count; slot++)
          PositionedDirectional(
            start: left(slot),
            top: 0,
            bottom: 0,
            width: slot == NavDock.sendSlot ? _Dims.sendWidth : tabWidth,
            child: _DockSlot(
              tab: NavDock._tabs(context.l10n)[slot],
              send: slot == NavDock.sendSlot,
              on: on(slot),
              selected: widget.selected == slot,
              colors: colors,
              // One size for all five names, so on a narrow phone the long
              // ones aren't squeezed next to bigger short ones.
              labelRoom: math.min(1.15, tabWidth / 60),
              onTap: () => widget.onSelect(slot),
            ),
          ),
      ],
    );
  }
}

class _DockColors {
  const _DockColors({
    required this.bar,
    required this.edge,
    required this.shadow,
    required this.pillGlow,
    required this.icon,
    required this.label,
    required this.labelOn,
  });

  factory _DockColors.of(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return dark
        ? const _DockColors(
            bar: Brand.darkSurfaceHigh,
            edge: Color(0x1FFFFFFF),
            shadow: Color(0x80000000),
            pillGlow: Color(0x666A3DF0),
            icon: Color(0xB3FFFFFF),
            label: Color(0xB3FFFFFF),
            labelOn: Colors.white,
          )
        : const _DockColors(
            bar: Colors.white,
            edge: Color(0x146A3DF0),
            shadow: Color(0x386A3DF0),
            pillGlow: Color(0x596A3DF0),
            icon: Brand.grey700,
            label: Brand.grey700,
            labelOn: Brand.royal,
          );
  }

  final Color bar;
  final Color edge;
  final Color shadow;
  final Color pillGlow;
  final Color icon;
  final Color label;
  final Color labelOn;
}

/// The bar: a rounded rectangle with a smooth cradle for the Send button.
/// Each side of the cradle is one S-curve, flat where it leaves the bar's
/// top edge and meeting the ring round the button on its tangent, so there
/// are no corners anywhere.
class _BarPainter extends CustomPainter {
  const _BarPainter(this.colors);

  final _DockColors colors;

  static Path _shape(Size size) {
    final bar = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, _Dims.overhang, size.width, _Dims.barHeight),
          const Radius.circular(_Dims.barRadius),
        ),
      );
    const top = _Dims.overhang;
    const r = _Dims.cradleRadius;
    const w = _Dims.cradleHalfWidth;
    const cy = _Dims.sendRadius;
    final x = size.width / 2;
    // Where the S-curves meet the ring, in radians below the horizontal.
    const meet = 0.3;
    final mx = r * math.cos(meet);
    final my = cy + r * math.sin(meet);
    // Tangent of the ring there, heading down into the cradle.
    final tx = math.sin(meet);
    final ty = math.cos(meet);
    final pull = (my - top) * 0.6;
    final flat = (w - mx) * 0.62;
    final cradle = Path()
      ..moveTo(x - w, top - 20)
      ..lineTo(x - w, top)
      ..cubicTo(x - w + flat, top, x - mx - tx * pull, my - ty * pull, x - mx, my)
      ..arcTo(Rect.fromCircle(center: Offset(x, cy), radius: r), math.pi - meet, -(math.pi - 2 * meet), false)
      ..cubicTo(x + mx + tx * pull, my - ty * pull, x + w - flat, top, x + w, top)
      ..lineTo(x + w, top - 20)
      ..close();
    return Path.combine(PathOperation.difference, bar, cradle);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final shape = _shape(size);
    canvas
      ..drawPath(
        shape.shift(const Offset(0, 8)),
        Paint()
          ..color = colors.shadow
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
      )
      ..drawPath(shape, Paint()..color = colors.bar)
      ..drawPath(
        shape,
        Paint()
          ..color = colors.edge
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
  }

  @override
  bool shouldRepaint(_BarPainter old) => old.colors.bar != colors.bar || old.colors.shadow != colors.shadow;
}

/// One slot: an icon with its name under it, or the raised Send button.
class _DockSlot extends StatefulWidget {
  const _DockSlot({
    required this.tab,
    required this.send,
    required this.on,
    required this.selected,
    required this.colors,
    required this.labelRoom,
    required this.onTap,
  });

  final _Tab tab;
  final bool send;

  /// 0 = resting, 1 = the current tab.
  final double on;

  final bool selected;
  final _DockColors colors;

  /// The most the name may grow (or, below 1, has to shrink) to fit.
  final double labelRoom;

  final VoidCallback onTap;

  @override
  State<_DockSlot> createState() => _DockSlotState();
}

class _DockSlotState extends State<_DockSlot> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final on = widget.on;
    final colors = widget.colors;
    final icon = widget.send
        ? _SendButton(icon: widget.tab.icon, on: on)
        : AppIcon(
            on > 0.5 ? widget.tab.selectedIcon : widget.tab.icon,
            size: 23,
            color: Color.lerp(colors.icon, Colors.white, on),
          );
    return Semantics(
      button: true,
      selected: widget.selected,
      label: widget.tab.semantics,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _down = true),
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) => setState(() => _down = false),
        onTap: widget.onTap,
        child: ExcludeSemantics(
          child: Stack(
            children: [
              _centered(
                y: widget.send ? _Dims.sendRadius : _Dims.iconY,
                height: 2 * _Dims.sendRadius,
                child: AnimatedScale(scale: _down ? 0.88 : 1, duration: const Duration(milliseconds: 120), child: icon),
              ),
              _centered(
                y: _Dims.labelY,
                height: 18,
                // The bar can't grow, so big text only grows a little here.
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: math.max(1, widget.labelRoom),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      widget.tab.label,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: 11.5 * math.min(1, widget.labelRoom),
                        height: 1.2,
                        letterSpacing: 0.1,
                        fontWeight: widget.selected ? FontWeight.w700 : FontWeight.w600,
                        color: Color.lerp(colors.label, colors.labelOn, on),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _centered({required double y, required double height, required Widget child}) => Positioned(
    left: 0,
    right: 0,
    top: y - height / 2,
    height: height,
    child: Center(child: child),
  );
}

/// The raised round "+". On the Send tab it gets a white ring just inside its
/// edge and its plus makes a quarter turn.
class _SendButton extends StatelessWidget {
  const _SendButton({required this.icon, required this.on});

  final IconData icon;
  final double on;

  /// Violet to candy pink, so it stands apart from the violet pill.
  static const _gradient = [Color(0xFF7B5CFF), Brand.pink];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 2 * _Dims.sendRadius,
      height: 2 * _Dims.sendRadius,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: _gradient),
        boxShadow: [
          BoxShadow(
            color: _gradient.last.withValues(alpha: 0.32 + 0.16 * on),
            blurRadius: 12 + 4 * on,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      foregroundDecoration: const BoxDecoration(
        shape: BoxShape.circle,
        // A little light from above.
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.center,
          colors: [Color(0x3DFFFFFF), Color(0x00FFFFFF)],
        ),
      ),
      child: Container(
        margin: const EdgeInsets.all(3.5),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.92 * on), width: 2),
        ),
        child: Transform.rotate(
          angle: on * math.pi / 2,
          child: AppIcon(icon, size: 28, color: Colors.white),
        ),
      ),
    );
  }
}
