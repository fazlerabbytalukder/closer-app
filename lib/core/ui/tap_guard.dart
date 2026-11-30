import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Stops a fast double tap, or several buttons tapped at once, from opening
/// two pages, dialogs or sheets (or closing two at once).
///
/// Every navigator gets a [TapGuardObserver]. When a route is pushed or
/// popped, taps are ignored until its transition is over, and fingers already
/// on the screen are cancelled. [TapGuard], around the whole app, does the
/// ignoring. Navigation started from code is never blocked.
abstract final class TapGuardBlock {
  static const minDuration = Duration(milliseconds: 300);
  static const maxDuration = Duration(milliseconds: 800);

  static bool _blocked = false;
  static Timer? _timer;
  static final Set<int> _activePointers = {};

  /// True while taps are being ignored.
  static bool get isBlocked => _blocked;

  /// Ignores taps for [duration] (clamped to [minDuration]..[maxDuration]).
  static void start(Duration duration) {
    final ms = duration.inMilliseconds.clamp(minDuration.inMilliseconds, maxDuration.inMilliseconds);
    _blocked = true;
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: ms), () => _blocked = false);
    if (_activePointers.isEmpty) return;
    // Observers run while the navigator builds: cancel touches after the
    // frame so cancel callbacks (ink splashes, setState) are safe.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _activePointers.toList().forEach(GestureBinding.instance.cancelPointer);
      _activePointers.clear();
    });
  }

  /// go_router changes its route information during the tap but builds the
  /// new page a frame later, so a second tap in the same frame would still
  /// get through. Watching the route information blocks right away.
  /// Returns a function that stops watching.
  static VoidCallback watchRouteChanges(ValueListenable<RouteInformation> provider) {
    var last = provider.value;
    void onChange() {
      final value = provider.value;
      // Router refreshes notify too, without changing the value: ignore them.
      if (identical(value, last)) return;
      last = value;
      start(const Duration(milliseconds: 400));
    }

    provider.addListener(onChange);
    return () => provider.removeListener(onChange);
  }

  @visibleForTesting
  static void reset() {
    _timer?.cancel();
    _timer = null;
    _blocked = false;
    _activePointers.clear();
  }
}

/// Starts a [TapGuardBlock] whenever its navigator pushes or pops a route.
/// Use one instance per navigator.
class TapGuardObserver extends NavigatorObserver {
  // Fixed times that cover the app's page, dialog and sheet transitions.
  // Don't read route.transitionDuration here: Material routes look it up
  // through their navigator, which isn't ready yet in didPush (crashes).
  static const _push = Duration(milliseconds: 450);
  static const _pop = Duration(milliseconds: 350);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) => TapGuardBlock.start(_push);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => TapGuardBlock.start(_pop);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) => TapGuardBlock.start(_push);
}

/// Wrap the whole app (MaterialApp.builder) so taps are ignored while a
/// [TapGuardBlock] is active.
class TapGuard extends StatelessWidget {
  const TapGuard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (e) => TapGuardBlock._activePointers.add(e.pointer),
      onPointerUp: (e) => TapGuardBlock._activePointers.remove(e.pointer),
      onPointerCancel: (e) => TapGuardBlock._activePointers.remove(e.pointer),
      child: _TapAbsorber(child: child),
    );
  }
}

class _TapAbsorber extends SingleChildRenderObjectWidget {
  const _TapAbsorber({required super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderTapAbsorber();
}

/// Reads [TapGuardBlock.isBlocked] at hit-test time, so blocking takes effect
/// immediately without a rebuild.
class _RenderTapAbsorber extends RenderProxyBox {
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (TapGuardBlock.isBlocked) {
      // Swallow the touch so nothing underneath reacts to it.
      if (size.contains(position)) result.add(BoxHitTestEntry(this, position));
      return size.contains(position);
    }
    return super.hitTest(result, position: position);
  }
}

/// go_router `onEnter` guard against duplicate pages.
///
/// A button that awaits something (saving, a server call) before pushing
/// gets every extra tap through while it waits, and each one pushes the page
/// later, after the [TapGuard] has stopped looking. This drops a push of the
/// page that is already on top, and a push that comes right after another
/// push. Only pushes are checked: go, redirects and refreshes always pass.
class DuplicatePushGuard {
  static const window = Duration(milliseconds: 500);

  Object? _lastInfo;
  bool _recentPush = false;
  Timer? _timer;

  OnEnterResult call(BuildContext context, GoRouterState current, GoRouterState next, GoRouter router) {
    final info = router.routeInformationProvider.value;
    // Same route information as last time: a refresh or re-parse, not a tap.
    if (identical(info, _lastInfo)) return const Allow();
    _lastInfo = info;
    final state = info.state;
    if (state is! RouteInformationState || state.type != NavigatingType.push) return const Allow();
    if (_recentPush || next.uri == current.uri) {
      // Let anyone awaiting the push carry on, as if the page was closed.
      final completer = state.completer;
      if (completer != null && !completer.isCompleted) completer.complete();
      return const Block.stop();
    }
    _recentPush = true;
    _timer?.cancel();
    _timer = Timer(window, () => _recentPush = false);
    return const Allow();
  }

  void dispose() => _timer?.cancel();
}
