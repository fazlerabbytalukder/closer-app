import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/event_popups.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// What this phone still has to allow for event pop-ups (asked again when
/// the app comes back from the settings page).
final popupNeedProvider = FutureProvider.autoDispose<PopupNeed?>((ref) {
  final listener = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(listener.dispose);
  return EventPopups.missing();
});

/// Yellow card while something is planned but this phone can't open it at
/// its time (your partner may have planned it, so it's asked here too).
/// Nothing otherwise. [onHome] it can be closed for good: the calendar and
/// the date planner go on offering it.
class EventPopupNotice extends ConsumerWidget {
  const EventPopupNotice({this.onHome = false, super.key});

  final bool onHome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final need = ref.watch(popupNeedProvider).value;
    final now = DateTime.now();
    final planned = (ref.watch(eventsProvider).value ?? const <Countdown>[]).any((e) => e.beginsAt(now) != null);
    if (need == null || !planned) return const SizedBox.shrink();
    final card = 'event_popups_${need.name}';
    if (onHome && ref.watch(homeHiddenProvider).contains(card)) return const SizedBox.shrink();
    final (title, body) = switch (need) {
      PopupNeed.onTop => (
        'Show events on your screen',
        'So each one opens by itself at its time, even on the lock screen. Tap to allow.',
      ),
      PopupNeed.exact => ('Allow alarms', 'So your events open and ring right on time on this phone. Tap to allow.'),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: SoftTone.yellow.fill(context),
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => unawaited(allowEventPopups(context)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
            child: Row(
              children: [
                const IconTile(icon: AppIcons.alarm, tone: SoftTone.yellow, size: 42),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.tt.titleSmall),
                      const SizedBox(height: 2),
                      Text(body, style: context.tt.bodySmall?.copyWith(height: 1.35, color: context.cc.muted)),
                    ],
                  ),
                ),
                if (onHome)
                  CardCloseButton(
                    onTap: () {
                      ref.read(homeHiddenProvider.notifier).hide(card).ignore();
                      showHint(context, 'You can still turn this on from the calendar');
                    },
                  )
                else
                  AppIcon(AppIcons.chevronRight, color: SoftTone.yellow.ink(context)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

const _askedKey = 'event_popups_asked';
const _alarmAskedKey = 'event_alarms_asked';

/// After planning something: asks once to let it open on the screen, and
/// once more with its first [alarm] (it can't be turned off on the lock
/// screen otherwise). Said no to, the [EventPopupNotice] cards still offer it.
Future<void> askForEventPopups(BuildContext context, WidgetRef ref, {bool alarm = false}) async {
  final prefs = ref.read(prefsProvider);
  if (prefs.getBool(alarm ? _alarmAskedKey : _askedKey) ?? false) return;
  if (await EventPopups.missing() == null || !context.mounted) return;
  unawaited(prefs.setBool(_askedKey, true));
  if (alarm) unawaited(prefs.setBool(_alarmAskedKey, true));
  // Not awaited: the form closes underneath meanwhile.
  unawaited(allowEventPopups(context, alarm: alarm));
}

/// Says what is missing and that the phone's Settings will open for it, then
/// opens them: without a word it looks as if the app had closed. Back with
/// that allowed, the same for the next one, if there is another.
Future<void> allowEventPopups(BuildContext context, {bool alarm = false}) async {
  // The page that asked may be gone by the time the user is back.
  final app = Navigator.of(context, rootNavigator: true).context;
  PopupNeed? before;
  while (true) {
    final need = await EventPopups.missing();
    // All allowed, or not allowed this time: the card still offers it.
    if (need == null || need == before || !app.mounted) return;
    before = need;
    final (title, body) = switch (need) {
      PopupNeed.onTop => (
        alarm ? 'See your alarm when it rings' : 'Never miss it',
        '${alarm ? 'It can open on your screen, even when your phone is locked, so you can turn it off or have it ring again later.' : 'When it’s time, Duosy can open it on your screen, even over other apps or when your phone is locked. No sound.'} '
            'Your phone’s Settings open next: find Duosy, turn on “Allow display over other apps”, then come back.',
      ),
      PopupNeed.exact => (
        'Right on time',
        'So your events open and ring on the minute. '
            'Your phone’s Settings open next: turn on “Allow setting alarms and reminders” for Duosy, then come back.',
      ),
    };
    final ok = await showSoftDialog(
      app,
      icon: const AppIcon(AppIcons.alarm),
      tone: SoftTone.yellow,
      title: title,
      body: body,
      ok: 'Open settings',
    );
    if (!(ok ?? false)) return;
    if (!await EventPopups.openSettings(need)) {
      if (app.mounted) showHint(app, 'Couldn’t open Settings. Open them yourself and look for Duosy under Apps.');
      return;
    }
  }
}
