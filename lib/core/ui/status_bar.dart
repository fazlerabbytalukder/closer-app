import 'dart:math' as math;

import 'package:closer_app/core/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The clock, signal and battery at the top of the screen, in a colour that
/// can be read on what's under them.
///
/// The app wraps every page in the plain one: dark on light pages, white in
/// dark mode. Whatever reaches the top of the screen in a dark colour of its
/// own (the violet headers, the call, a snap) wraps itself in [StatusBarIcons.onDark].
/// Without this a page keeps the colour of the page before it.
class StatusBarIcons extends StatelessWidget {
  const StatusBarIcons({required this.child, super.key}) : _white = false;
  const StatusBarIcons.onDark({required this.child, super.key}) : _white = true;

  final Widget child;
  final bool _white;

  @override
  Widget build(BuildContext context) {
    final white = _white || Theme.of(context).brightness == Brightness.dark;
    // Only the status bar: the navigation bar at the bottom stays as it is.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: white ? Brightness.light : Brightness.dark,
        statusBarBrightness: white ? Brightness.dark : Brightness.light,
      ),
      child: child,
    );
  }
}

/// Keeps the clock readable while a page scrolls: puts [child] (the scroll
/// view, which reaches the top of the screen) under a soft strip in the
/// colour of whatever the clock is on. That is violet while the page's violet
/// header is still up there, and the page's own colour after it. Nothing shows
/// until the page scrolls.
class ClockFade extends StatefulWidget {
  const ClockFade({required this.child, super.key});

  final Widget child;

  /// For the violet header: tells the page's fade how tall the header is.
  static CustomPainter? headerMeter(BuildContext context) {
    final state = context.getInheritedWidgetOfExactType<_ClockFadeScope>()?.state;
    return state == null ? null : _HeaderMeter(state);
  }

  @override
  State<ClockFade> createState() => _ClockFadeState();
}

class _ClockFadeState extends State<ClockFade> {
  final _offset = ValueNotifier<double>(0);

  /// The violet header at the top of the page; 0 when there is none.
  double _header = 0;

  @override
  void dispose() {
    _offset.dispose();
    super.dispose();
  }

  /// Only the page's own scrolling, not a list inside it.
  bool _scrolled(int depth, ScrollMetrics m) {
    if (depth == 0 && m.axis == Axis.vertical) _offset.value = math.max(0, m.pixels);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final page = Theme.of(context).scaffoldBackgroundColor;
    return _ClockFadeScope(
      state: this,
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          NotificationListener<ScrollMetricsNotification>(
            onNotification: (n) => _scrolled(n.depth, n.metrics),
            child: NotificationListener<ScrollNotification>(
              onNotification: (n) => _scrolled(n.depth, n.metrics),
              child: widget.child,
            ),
          ),
          if (top > 0)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: top + 14,
              child: IgnorePointer(
                child: ValueListenableBuilder<double>(
                  valueListenable: _offset,
                  builder: (context, offset, _) {
                    if (offset == 0) return const SizedBox.shrink();
                    // 0 on the violet header, 1 once its edge has passed the clock.
                    final past = _header == 0 ? 1.0 : ((top - (_header - offset)) / top).clamp(0.0, 1.0);
                    final color = Color.lerp(Brand.royal, page, past)!.withValues(alpha: (offset / 20).clamp(0.0, 1.0));
                    final strip = DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [color, color, color.withValues(alpha: 0)],
                          stops: const [0, 0.7, 1],
                        ),
                      ),
                    );
                    return past < 0.5 ? StatusBarIcons.onDark(child: strip) : StatusBarIcons(child: strip);
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ClockFadeScope extends InheritedWidget {
  const _ClockFadeScope({required this.state, required super.child});

  final _ClockFadeState state;

  @override
  bool updateShouldNotify(_ClockFadeScope old) => false;
}

/// Paints nothing: it is laid out with the header, so it knows its height.
class _HeaderMeter extends CustomPainter {
  const _HeaderMeter(this.state);

  final _ClockFadeState state;

  @override
  void paint(Canvas canvas, Size size) => state._header = size.height;

  @override
  bool shouldRepaint(_HeaderMeter old) => old.state != state;
}
