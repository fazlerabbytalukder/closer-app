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
    body = 'Notifications are off for Duosy, so calls can’t ring. Turn them on, then calls pop up on top.';
  } else if (!s.fullScreen) {
    body =
        'Android needs your OK to show a call on top of the screen and on the lock screen. '
        'Turn on “Allow full screen notifications” for Duosy.';
  } else if (s.channelTooQuiet) {
    body = 'Calls are set to arrive quietly. In “Incoming calls”, turn on pop-up (or set it to Urgent).';
  } else if (s.bannerSwitchLikelyOff) {
    body =
        'On this phone new apps can’t pop up until you allow it. In “Incoming calls”, '
        'turn on “Floating notifications” / “Banners” (and lock screen), so calls show on top.';
  } else {
    body = 'Calls should already pop up on top. If one didn’t, check “Incoming calls” in Duosy’s notification settings.';
  }
  final go = await showSoftDialog(
    context,
    icon: const AppIcon(AppIcons.callFilled),
    title: 'Let calls pop up',
    body: body,
    ok: 'Open settings',
  );
  if (!(go ?? false)) return false;
  final opened = await CallAlerts.openFix(s);
  if (!opened && context.mounted) {
    showToast(context, 'Open Settings › Notifications › Duosy › Incoming calls');
  }
  return opened;
}
