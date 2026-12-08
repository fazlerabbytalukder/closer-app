import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Soft gradient backdrop + a floating notched dock (plan 9.3). The dock
/// slides away while a page is scrolled down and comes back on the way up.
class AppShell extends StatefulWidget {
  const AppShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool _dockShown = true;

  void _showDock(bool shown) {
    if (shown != _dockShown) setState(() => _dockShown = shown);
  }

  @override
  void didUpdateWidget(AppShell old) {
    super.didUpdateWidget(old);
    // A new tab always starts with the dock showing.
    if (old.shell.currentIndex != widget.shell.currentIndex) _dockShown = true;
  }

  /// Hides on a downward drag, shows on an upward one or back at the top.
  /// Sideways scrollers (photo strips, tab pages) are ignored.
  bool _onScroll(ScrollNotification n) {
    if (n.metrics.axis != Axis.vertical) return false;
    if (n is UserScrollNotification) {
      switch (n.direction) {
        case ScrollDirection.reverse:
          // Not on pages too short to scroll.
          if (n.metrics.maxScrollExtent > 0) _showDock(false);
        case ScrollDirection.forward:
          _showDock(true);
        case ScrollDirection.idle:
          break;
      }
    } else if (n is ScrollUpdateNotification && n.metrics.pixels <= n.metrics.minScrollExtent) {
      _showDock(true);
    } else if (n is ScrollEndNotification && n.metrics.pixels >= n.metrics.maxScrollExtent) {
      // Nothing more below: bring it back to reach the tabs.
      _showDock(true);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final shell = widget.shell;
    void go(int branch) {
      unawaited(branch == 2 ? HapticFeedback.mediumImpact() : HapticFeedback.selectionClick());
      _showDock(true);
      shell.goBranch(branch, initialLocation: branch == shell.currentIndex);
    }

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: SoftBackground(child: shell),
      ),
      bottomNavigationBar: AnimatedSlide(
        offset: Offset(0, _dockShown ? 0 : 1.3),
        duration: const Duration(milliseconds: 320),
        curve: _dockShown ? Curves.easeOutCubic : Curves.easeInCubic,
        child: AnimatedOpacity(
          opacity: _dockShown ? 1 : 0,
          duration: const Duration(milliseconds: 260),
          child: IgnorePointer(
            ignoring: !_dockShown,
            child: _NotchDock(
              selected: shell.currentIndex,
              onSelect: go,
              tabs: const [
                _Tab(AppIcons.home, AppIcons.homeFilled, 'Home'),
                _Tab(AppIcons.favorite, AppIcons.favoriteFilled, 'Together'),
                _Tab(AppIcons.add, AppIcons.add, 'Send to their widget'),
                _Tab(AppIcons.image, AppIcons.imageFilled, 'Memories'),
                _Tab(AppIcons.person, AppIcons.personFilled, 'Me'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Tab {
  const _Tab(this.icon, this.selectedIcon, this.label);

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// Floating purple dock with a bubble sunk into a smooth notch under the
/// current tab (the middle "+" is the Send tab). Switching: the old icon
/// drops back into the bar, the bubble and its notch glide over, then the
/// new icon rises into the bubble.
class _NotchDock extends StatefulWidget {
  const _NotchDock({required this.selected, required this.onSelect, required this.tabs});

  /// Branch index (0 home, 1 together, 2 send, 3 memories, 4 me), which is
  /// also the dock slot.
  final int selected;
  final ValueChanged<int> onSelect;
  final List<_Tab> tabs;

  static const slots = 5;

  /// Space above the bar for the bubble's top.
  static const top = 10.0;
  static const barHeight = 62.0;
  static const height = top + barHeight;
  static const barRadius = 20.0;

  /// Keeps the outer slots' notches clear of the bar's round corners.
  static const sidePadding = 38.0;

  static const bubbleRadius = 22.0;

  /// Bubble centre: sunk into the bar, only its top peeks above (as in the
  /// reference).
  static const bubbleY = top + 19;

  /// The notch hugs the bubble with this gap...
  static const notchRadius = bubbleRadius + 5;

  /// ...and flares out this far either side at the bar's top edge.
  static const notchHalfWidth = notchRadius + 27;

  /// How far a selected icon rises (bar middle to bubble middle).
  static const lift = top + barHeight / 2 - bubbleY;

  @override
  State<_NotchDock> createState() => _NotchDockState();
}

class _NotchDockState extends State<_NotchDock> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 640), value: 1);

  /// Bubble slots the current move goes between.
  late int _from = widget.selected;
  late int _to = _from;

  @override
  void didUpdateWidget(_NotchDock old) {
    super.didUpdateWidget(old);
    final target = widget.selected;
    if (target != _to) {
      // Start from wherever the bubble is heading, so quick taps chain.
      _from = _to;
      _to = target;
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  /// Old icon drops, bubble glides, new icon rises.
  static const _drop = Interval(0, 0.32, curve: Curves.easeIn);
  static const _glide = Interval(0.1, 0.8, curve: Curves.easeInOutCubic);
  static const _rise = Interval(0.6, 1, curve: Curves.easeOutBack);

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final colors = _DockColors.of(dark: dark);
    return Padding(
      padding: EdgeInsets.fromLTRB(Space.m, 0, Space.m, math.max(bottomInset, Space.m)),
      child: SizedBox(
        height: _NotchDock.height,
        child: LayoutBuilder(
          builder: (context, box) {
            final slotW = (box.maxWidth - 2 * _NotchDock.sidePadding) / _NotchDock.slots;
            double slotX(int slot) => _NotchDock.sidePadding + slotW * (slot + 0.5);
            return AnimatedBuilder(
              animation: _c,
              builder: (context, _) {
                final t = _c.value;
                final x = lerpDouble(slotX(_from), slotX(_to), _glide.transform(t))!;
                // How far each slot's icon is raised into the bubble (0..1).
                double raised(int slot) {
                  if (_from == _to) return slot == _to ? 1 : 0;
                  if (slot == _to) return _rise.transform(t);
                  if (slot == _from) return 1 - _drop.transform(t);
                  return 0;
                }

                Widget item(int slot, double dx) {
                  final tab = widget.tabs[slot];
                  return _DockItem(
                    icon: tab.icon,
                    selectedIcon: tab.selectedIcon,
                    label: tab.label,
                    dx: dx,
                    raised: raised(slot),
                    selected: widget.selected == slot,
                    colors: colors,
                    onTap: () => widget.onSelect(slot),
                  );
                }

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: CustomPaint(painter: _DockPainter(notchX: x, colors: colors)),
                    ),
                    Positioned(
                      left: x - _NotchDock.bubbleRadius,
                      top: _NotchDock.bubbleY - _NotchDock.bubbleRadius,
                      child: Container(
                        width: _NotchDock.bubbleRadius * 2,
                        height: _NotchDock.bubbleRadius * 2,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: colors.bubble,
                          ),
                          boxShadow: [
                            BoxShadow(color: colors.bubbleGlow, blurRadius: 12, offset: const Offset(0, 5)),
                          ],
                        ),
                      ),
                    ),
                    // The outer slots' tap targets reach the bar's ends.
                    Positioned.fill(
                      child: Row(
                        children: [
                          for (var slot = 0; slot < _NotchDock.slots; slot++)
                            SizedBox(
                              width: slotW + (slot == 0 || slot == _NotchDock.slots - 1 ? _NotchDock.sidePadding : 0),
                              child: item(
                                slot,
                                slot == 0
                                    ? _NotchDock.sidePadding / 2
                                    : (slot == _NotchDock.slots - 1 ? -_NotchDock.sidePadding / 2 : 0),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _DockColors {
  const _DockColors({
    required this.bar,
    required this.bubble,
    required this.bubbleGlow,
    required this.icon,
    required this.iconOn,
    required this.shadow,
    required this.gap,
  });

  factory _DockColors.of({required bool dark}) => dark
      ? const _DockColors(
          bar: [Brand.darkSurfaceHigh, Brand.darkSurface],
          bubble: [Brand.royalLight, Brand.royal],
          bubbleGlow: Color(0x666A3DF0),
          icon: Color(0x99FFFFFF),
          iconOn: Colors.white,
          shadow: Color(0x73000000),
          gap: Brand.darkBg,
        )
      : const _DockColors(
          bar: [Brand.royalLight, Brand.royal, Brand.blue700],
          bubble: [Brand.royalLight, Brand.blue700],
          bubbleGlow: Color(0x596A3DF0),
          icon: Color(0xB3FFFFFF),
          iconOn: Colors.white,
          shadow: Color(0x666A3DF0),
          gap: Color(0xFFF6F2FF),
        );

  final List<Color> bar;
  final List<Color> bubble;
  final Color bubbleGlow;
  final Color icon;
  final Color iconOn;
  final Color shadow;

  /// Fills the notch round the bubble, so whatever scrolls behind the dock
  /// never shows through it.
  final Color gap;
}

/// The bar: a rounded rectangle with a smooth notch at [notchX]. Each side
/// of the notch is one S-curve, flat where it leaves the bar's top edge and
/// meeting the ring round the bubble on its tangent, so there are no
/// corners anywhere.
class _DockPainter extends CustomPainter {
  const _DockPainter({required this.notchX, required this.colors});

  final double notchX;
  final _DockColors colors;

  static Path _bar(Size size) => Path()
    ..addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, _NotchDock.top, size.width, _NotchDock.barHeight),
        const Radius.circular(_NotchDock.barRadius),
      ),
    );

  /// The cut-out, closed above the bar.
  static Path _cut(double x) {
    const top = _NotchDock.top;
    const r = _NotchDock.notchRadius;
    const w = _NotchDock.notchHalfWidth;
    const cy = _NotchDock.bubbleY;
    // Where the S-curves meet the ring: a little below the bubble's middle,
    // so the walls slope outwards instead of overhanging it.
    const meet = 0.42; // radians below the horizontal
    final mx = r * math.cos(meet);
    final my = cy + r * math.sin(meet);
    // Tangent of the ring there, heading down into the notch.
    final tx = math.sin(meet);
    final ty = math.cos(meet);
    final pull = (my - top) * 0.62;
    final flat = (w - mx) * 0.58;
    return Path()
      ..moveTo(x - w, top - 20)
      ..lineTo(x - w, top)
      ..cubicTo(x - w + flat, top, x - mx - tx * pull, my - ty * pull, x - mx, my)
      ..arcTo(Rect.fromCircle(center: Offset(x, cy), radius: r), math.pi - meet, -(math.pi - 2 * meet), false)
      ..cubicTo(x + mx + tx * pull, my - ty * pull, x + w - flat, top, x + w, top)
      ..lineTo(x + w, top - 20)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final whole = _bar(size);
    canvas
      ..drawShadow(whole, colors.shadow, 10, false)
      ..drawPath(whole, Paint()..color = colors.gap);
    final path = Path.combine(PathOperation.difference, whole, _cut(notchX));
    canvas.drawPath(
      path,
      Paint()
        ..isAntiAlias = true
        ..shader = LinearGradient(colors: colors.bar).createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(_DockPainter old) => old.notchX != notchX || old.colors.bar != colors.bar;
}

/// A dock slot: a line icon in the bar, or its filled twin raised into the
/// bubble.
class _DockItem extends StatefulWidget {
  const _DockItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.raised,
    required this.colors,
    required this.onTap,
    this.selected = false,
    this.dx = 0,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;

  /// 0 = resting in the bar, 1 = up in the bubble.
  final double raised;

  final bool selected;
  final _DockColors colors;
  final VoidCallback onTap;

  /// Nudges the icon sideways (the outer slots' tap targets are wider).
  final double dx;

  @override
  State<_DockItem> createState() => _DockItemState();
}

class _DockItemState extends State<_DockItem> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final up = widget.raised.clamp(0.0, 1.0);
    return Semantics(
      button: true,
      selected: widget.selected,
      label: widget.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _down = true),
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) => setState(() => _down = false),
        onTap: widget.onTap,
        child: ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.only(top: _NotchDock.top),
            child: Center(
              child: Transform.translate(
                offset: Offset(widget.dx, -_NotchDock.lift * widget.raised),
                child: AnimatedScale(
                  scale: _down ? 0.86 : 1 + 0.06 * up,
                  duration: const Duration(milliseconds: 120),
                  child: AppIcon(
                    up > 0.5 ? widget.selectedIcon : widget.icon,
                    size: 23,
                    color: Color.lerp(widget.colors.icon, widget.colors.iconOn, up),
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
