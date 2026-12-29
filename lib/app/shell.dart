import 'dart:async';

import 'package:closer_app/app/nav_dock.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Soft gradient backdrop + the floating dock (plan 9.3). The dock
/// slides away while a page is scrolled down and comes back on the way up.
class AppShell extends StatefulWidget {
  const AppShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  bool _dockShown = true;

  /// How far a page has to move one way before the dock follows. A finger
  /// often slips back a little as it lifts, which is not a change of mind.
  static const _turn = 12.0;

  /// How far the page has moved since it last turned (down is positive).
  double _travel = 0;
  bool _userScrolls = false;

  void _showDock(bool shown) {
    if (shown != _dockShown) setState(() => _dockShown = shown);
  }

  @override
  void didUpdateWidget(AppShell old) {
    super.didUpdateWidget(old);
    // A new tab always starts with the dock showing.
    if (old.shell.currentIndex != widget.shell.currentIndex) _dockShown = true;
  }

  /// Hides on the way down a page, shows on the way up or back at the top.
  /// Sideways scrollers (photo strips, tab pages) are ignored.
  bool _onScroll(ScrollNotification n) {
    if (n.metrics.axis != Axis.vertical) return false;
    if (n is UserScrollNotification) {
      _userScrolls = n.direction != ScrollDirection.idle;
      if (!_userScrolls) _travel = 0;
    } else if (n is ScrollUpdateNotification) {
      final delta = n.scrollDelta ?? 0;
      _travel = delta.sign == _travel.sign ? _travel + delta : delta;
      if (n.metrics.pixels <= n.metrics.minScrollExtent) {
        _showDock(true);
      } else if (_userScrolls && _travel.abs() >= _turn) {
        _showDock(_travel < 0);
      }
    } else if (n is ScrollEndNotification && n.metrics.pixels >= n.metrics.maxScrollExtent) {
      // Nothing more below: bring it back to reach the tabs.
      _showDock(true);
    }
    return false;
  }

  /// A page that opens, or changes size, while at its top or its end shows
  /// the dock too: one that fits the screen can't be scrolled to bring it back.
  bool _onMetrics(ScrollMetricsNotification n) {
    final m = n.metrics;
    final atAnEnd = m.pixels <= m.minScrollExtent || m.pixels >= m.maxScrollExtent;
    if (mounted && m.axis == Axis.vertical && atAnEnd) _showDock(true);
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
        child: NotificationListener<ScrollMetricsNotification>(
          onNotification: _onMetrics,
          child: SoftBackground(child: shell),
        ),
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
            child: NavDock(selected: shell.currentIndex, onSelect: go),
          ),
        ),
      ),
    );
  }
}
