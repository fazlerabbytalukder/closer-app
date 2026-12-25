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
