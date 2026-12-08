import 'dart:async';

import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Text for an error shown on screen: our own friendly messages as they are,
/// anything unexpected (a crash, a plugin error) as a plain sentence.
String describeError(Object error) => switch (error) {
  LimitReachedException(:final message) => message,
  CloserException(:final message) => message,
  _ => 'Something went wrong. Please try again.',
};

/// Runs a user action: shows friendly errors as a toast and opens the paywall
/// when a free limit is hit. Returns true on success.
Future<bool> runAction(BuildContext context, Future<void> Function() action) async {
  try {
    await action();
    return true;
  } on LimitReachedException catch (e) {
    if (context.mounted) {
      showToast(context, e.message, icon: Icons.workspace_premium_rounded, tone: SoftTone.yellow);
      // With monetization off there's nothing to buy.
      if (AppConfig.monetizationEnabled) await context.push('/paywall?from=${e.limit}');
    }
  } on CloserException catch (e) {
    if (context.mounted) showToast(context, e.message, icon: Icons.info_outline_rounded, tone: SoftTone.blue);
  } on Object catch (e) {
    debugPrint('Action failed: $e');
    if (context.mounted) {
      showToast(
        context,
        'Something went wrong. Please try again.',
        icon: Icons.error_outline_rounded,
        tone: SoftTone.red,
      );
    }
  }
  return false;
}

/// Disposes a controller used by a sheet or dialog once that route has
/// finished animating away (disposing right after `await showX(...)` breaks
/// the closing animation, which still builds the text field).
void disposeAfterRoute(ChangeNotifier controller) {
  Future<void>.delayed(const Duration(milliseconds: 800), controller.dispose).ignore();
}

Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String body,
  String ok = 'OK',
  bool destructive = false,
}) async {
  final res = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          style: destructive ? TextButton.styleFrom(foregroundColor: Theme.of(ctx).colorScheme.error) : null,
          child: Text(ok),
        ),
      ],
    ),
  );
  return res ?? false;
}

/// Asks before Back (or a close button using `maybePop`) throws away what
/// was typed or drawn. [isDirty] is asked at that moment, so text typed
/// since the last build counts too. Popping in code (after saving) isn't
/// stopped.
class DiscardGuard extends StatelessWidget {
  const DiscardGuard({required this.isDirty, required this.child, this.what = 'this', super.key});

  final bool Function() isDirty;
  final Widget child;

  /// What would be lost, as in "Discard this letter?".
  final String what;

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) async {
      if (didPop) return;
      final nav = Navigator.of(context);
      if (isDirty()) {
        final ok = await confirm(
          context,
          title: 'Discard $what?',
          body: 'What you’ve written here will be lost.',
          ok: 'Discard',
          destructive: true,
        );
        if (!ok) return;
      }
      if (!nav.mounted) return;
      // Opened on its own (a link from a notification): back leaves the
      // app, as it would without the guard.
      nav.canPop() ? nav.pop() : unawaited(SystemNavigator.pop());
    },
    child: child,
  );
}
