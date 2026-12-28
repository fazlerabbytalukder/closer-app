import 'dart:async';

import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_moments/closer_moments.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:intl/intl.dart';

/// What the phone hasn't allowed yet for pop-ups to open at their time.
enum PopupNeed {
  /// "Display over other apps": without it only a notification comes.
  onTop,

  /// "Alarms & reminders": without it they may open minutes late.
  exact,
}

/// The pop-up at every calendar event's own time: a silent card that opens
/// by itself on both phones, over other apps and the lock screen, and stays
/// until it's answered. Set on the phone, so it needs no internet; the
/// reminder before the event and its alarm are separate (event_alarms.dart).
abstract final class EventPopups {
  /// A pop-up this old still opens (the phone was off). As MomentStore.KEEP_MS.
  static const late = Duration(hours: 12);

  @visibleForTesting
  static List<MomentPopup> plan(
    List<Countdown> events,
    DateTime now, {
    bool h24 = false,
    PairMode mode = PairMode.couple,
  }) => [
    for (final e in events)
      if (e.beginsAt(now, late: late) case final at?)
        MomentPopup(
          key: keyOf(e, at),
          at: at,
          emoji: e.emoji,
          headline: headline(e, mode),
          lateHeadline: e.hasTime ? 'This began at ${clockTimeAs(at, h24: h24)}' : headline(e, mode),
          title: e.title,
          detail: detail(e, at, h24: h24),
        ),
  ];

  /// The event and its beginning (MomentStore.java reads the time back).
  static String keyOf(Countdown e, DateTime begins) => '${e.id}@${begins.millisecondsSinceEpoch}';

  @visibleForTesting
  static String headline(Countdown e, [PairMode mode = PairMode.couple]) => switch (e.category) {
    EventCategory.date when mode == PairMode.friends =>
      e.hasTime ? 'It’s time to hang out!' : 'You’re hanging out today!',
    EventCategory.date => e.hasTime ? 'It’s time for your date!' : 'Your date is today!',
    EventCategory.meetup => e.hasTime ? 'It’s time to meet up!' : 'You’re meeting up today!',
    EventCategory.trip => e.hasTime ? 'It’s time for your trip!' : 'Your trip starts today!',
    EventCategory.call => e.hasTime ? 'It’s time for your call!' : 'Your call is today!',
    EventCategory.birthday => 'It’s a birthday today!',
    EventCategory.anniversary => 'It’s your anniversary!',
    EventCategory.other => e.hasTime ? 'It’s time!' : 'It’s today!',
  };

  /// "Friday 11 December, 7:00 PM · Online", then where.
  static String detail(Countdown e, DateTime at, {bool h24 = false}) => [
    [
      DateFormat('EEEE d MMMM').format(at) + (e.hasTime ? ', ${clockTimeAs(at, h24: h24)}' : ''),
      if (e.isDate && e.isVirtual) 'Online',
      if (e.isDate && !e.isVirtual) 'In person',
    ].join(' · '),
    if (e.place.trim().isNotEmpty) '📍 ${e.place.trim()}',
  ].join('\n');

  /// Sets this phone's pop-ups to match [events].
  static Future<void> sync(
    List<Countdown> events, {
    DateTime? now,
    bool h24 = false,
    PairMode mode = PairMode.couple,
  }) => MomentPopups.set(plan(events, now ?? DateTime.now(), h24: h24, mode: mode));

  /// What to ask the user for next; null when pop-ups just work. Swapped in
  /// tests.
  static Future<PopupNeed?> Function() missing = _missing;

  static Future<PopupNeed?> _missing() async {
    if (!await MomentPopups.canOpenOnTop() && await MomentPopups.canAskOnTop()) return PopupNeed.onTop;
    if (!await MomentPopups.canBeExact()) return PopupNeed.exact;
    return null;
  }

  /// Opens the phone's settings page for [PopupNeed] and waits until the user
  /// is back in the app; false when there's no such page. Swapped in tests.
  static Future<bool> Function(PopupNeed need) openSettings = _openSettings;

  static Future<bool> _openSettings(PopupNeed need) async {
    final back = Completer<void>();
    final listener = AppLifecycleListener(
      onResume: () {
        if (!back.isCompleted) back.complete();
      },
    );
    try {
      final opened = switch (need) {
        PopupNeed.onTop => await MomentPopups.openOnTopSettings(),
        PopupNeed.exact => await MomentPopups.openExactSettings(),
      };
      if (opened) await back.future;
      return opened;
    } finally {
      listener.dispose();
    }
  }
}
