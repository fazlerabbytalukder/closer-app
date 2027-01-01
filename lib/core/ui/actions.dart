import 'dart:async';

import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/ui/app_icon.dart';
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
      showToast(context, e.message, icon: AppIcons.workspacePremiumFilled, tone: SoftTone.yellow);
      // With monetization off there's nothing to buy.
      if (AppConfig.monetizationEnabled) await context.push('/paywall?from=${e.limit}');
    }
  } on CloserException catch (e) {
    if (context.mounted) showToast(context, e.message, icon: AppIcons.info, tone: SoftTone.blue);
  } on Object catch (e) {
    debugPrint('Action failed: $e');
    if (context.mounted) {
      showToast(context, context.l10n.commonSomethingWrong, icon: AppIcons.error, tone: SoftTone.red);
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
  String? ok,
  bool destructive = false,
}) async {
  // The design system's dialog: tinted icon, title, muted line, a pill
  // (red when it deletes or ends something) and a quiet Cancel.
  final res = await showSoftDialog(
    context,
    icon: AppIcon(destructive ? AppIcons.warningAmber : AppIcons.help),
    title: title,
    body: body,
    ok: ok ?? context.l10n.commonOk,
    cancel: context.l10n.commonCancel,
    tone: destructive ? SoftTone.red : SoftTone.violet,
    destructive: destructive,
  );
  return res ?? false;
}

/// What [DiscardGuard] asks about; the names are the cases of `discardTitle`
/// in the .arb files.
enum DiscardWhat { letter, surprise, changes, question, other }

/// Asks before Back (or a close button using `maybePop`) throws away what
/// was typed or drawn. [isDirty] is asked at that moment, so text typed
/// since the last build counts too. Popping in code (after saving) isn't
/// stopped.
class DiscardGuard extends StatelessWidget {
  const DiscardGuard({required this.isDirty, required this.child, this.what = DiscardWhat.other, super.key});

  final bool Function() isDirty;
  final Widget child;

  /// What would be lost, as in "Discard this letter?".
  final DiscardWhat what;

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) async {
      if (didPop) return;
      final nav = Navigator.of(context);
      if (isDirty()) {
        final ok = await confirm(
          context,
          title: context.l10n.discardTitle(what.name),
          body: context.l10n.discardBody,
          ok: context.l10n.discardOk,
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
