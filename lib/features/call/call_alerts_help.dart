import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/call_alerts.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:material_ui/material_ui.dart';

/// Explains why calls may not pop up on this phone and opens the settings
/// screen that fixes it. Returns whether a settings screen was opened.
Future<bool> showCallAlertsHelp(BuildContext context, {CallAlertStatus? status}) async {
  final s = status ?? await CallAlerts.status();
  if (s == null || !context.mounted) return false;
  final String body;
  if (!s.notifications) {
    body = context.l10n.haOff;
  } else if (!s.fullScreen) {
    body = context.l10n.haFull;
  } else if (s.channelTooQuiet) {
    body = context.l10n.haQuiet;
  } else if (s.bannerSwitchLikelyOff) {
    body = context.l10n.haFloat;
  } else {
    body = context.l10n.haFine;
  }
  final go = await showSoftDialog(
    context,
    icon: const AppIcon(AppIcons.callFilled),
    title: context.l10n.haTitle,
    body: body,
    ok: context.l10n.clSettings,
  );
  if (!(go ?? false)) return false;
  final opened = await CallAlerts.openFix(s);
  if (!opened && context.mounted) {
    showHint(context, context.l10n.haHint);
  }
  return opened;
}
