import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// What a pop-up says, and when it opens.
@immutable
class MomentPopup {
  const MomentPopup({
    required this.key,
    required this.at,
    required this.emoji,
    required this.headline,
    required this.lateHeadline,
    required this.title,
    required this.detail,
  });

  /// The same event at the same time keeps its key: answered once, it
  /// doesn't open again.
  final String key;
  final DateTime at;
  final String emoji;

  /// "It’s date time!"
  final String headline;

  /// Instead of [headline] when it's opened well after [at] (the phone was
  /// off): "This began at 7:00 PM".
  final String lateHeadline;
  final String title;
  final String detail;

  Map<String, Object> toMap() => {
    'key': key,
    'at': at.millisecondsSinceEpoch,
    'emoji': emoji,
    'headline': headline,
    'lateHeadline': lateHeadline,
    'title': title,
    'detail': detail,
  };
}

/// An event that rings an alarm before (or as) it begins.
@immutable
class MomentAlarm {
  const MomentAlarm({
    required this.moment,
    required this.at,
    required this.begins,
    required this.until,
    required this.emoji,
    required this.title,
    required this.detail,
    this.allDay = false,
    this.backup = false,
  });

  /// The event and its beginning: the [MomentPopup.key] of its pop-up.
  final String moment;

  /// When it rings. Null when it did already: it's still listed, so that
  /// putting it off keeps working until the event has begun.
  final DateTime? at;

  final DateTime begins;

  /// It can be put off up to here, never later.
  final DateTime until;
  final bool allDay;

  /// Rings as the event begins only because its reminder was already past
  /// when it was planned: not when the reminder did ring.
  final bool backup;
  final String emoji;
  final String title;
  final String detail;

  Map<String, Object> toMap() => {
    'moment': moment,
    if (at case final at?) 'at': at.millisecondsSinceEpoch,
    'begins': begins.millisecondsSinceEpoch,
    'until': until.millisecondsSinceEpoch,
    'allDay': allDay,
    'backup': backup,
    'emoji': emoji,
    'title': title,
    'detail': detail,
  };
}

/// Silent pop-ups that open by themselves at a set time, and alarms that ring
/// with a screen of their own, over other apps and the lock screen (Android).
///
/// Works from any isolate, including the FCM background handler. Every call
/// is a safe no-op elsewhere.
abstract final class MomentPopups {
  static const _channel = MethodChannel('closer_moments');

  /// Everything the pop-up and alarm screens say themselves, in English
  /// (Words.java looks them up by it; `%s` is filled in there).
  static const words = [
    'Alarm',
    'Missed alarm, %s',
    'Rings again at %s',
    'Alarm is off',
    'Slide to turn off',
    'Turn off',
    'Ring again in',
    'Ring again in %s',
    'Ring again at %s',
    'Sooner',
    'Later',
    'Got it',
    'Open Duosy',
    'Event pop-ups',
    "When an event begins, if Duosy can't open over other apps",
    'Calendar alarms',
    'Reminders you set to ring as an alarm',
    'Calendar alarms, full screen',
    'The sound while the alarm is open on your screen',
    'Calendar alarms ringing again',
    'While you’ve put an alarm off for a few minutes',
    '%s min',
    '%s hr',
    r'%1$s hr %2$s min',
    'In %s days',
    'Started at %s',
    'Starting now',
    'Starts in %s',
    'Starts tomorrow',
    'Starts in %s days',
    'Up to 24 hours',
    'Until the end of the day',
    'Up to %s, when it starts',
    'Today',
    'Tomorrow',
    'Close',
  ];

  /// Has them said in [language] instead: [words] to what to say.
  static Future<void> setWords(String language, Map<String, String> words) =>
      _call<void>('setWords', {'language': language, 'words': words});

  /// Replaces every pop-up this phone has set. Ones that already began stay
  /// open until answered as long as they're in the list.
  static Future<void> set(List<MomentPopup> popups) => _call<void>('set', [for (final p in popups) p.toMap()]);

  /// Replaces every alarm this phone has set: every event still on with an
  /// alarm. One that's ringing or was put off stops if its event isn't there.
  static Future<void> setAlarms(List<MomentAlarm> events) =>
      _call<void>('setAlarms', [for (final e in events) e.toMap()]);

  /// "Display over other apps" is on for the app.
  static Future<bool> canOpenOnTop() => _call<bool>('canOpenOnTop').then((v) => v ?? true);

  /// The user can turn that on at all: phones with little memory (Android Go)
  /// refuse it to every app.
  static Future<bool> canAskOnTop() => _call<bool>('canAskOnTop').then((v) => v ?? true);

  /// They may open on the minute (Android 12+ asks for "Alarms & reminders").
  static Future<bool> canBeExact() => _call<bool>('canBeExact').then((v) => v ?? true);

  /// The phone shows its time as 19:00, not 7:00 PM. With the app closed,
  /// Flutter itself doesn't know.
  static Future<bool> uses24Hour() => _call<bool>('uses24Hour').then((v) => v ?? false);

  static Future<bool> openOnTopSettings() => _call<bool>('openOnTopSettings').then((v) => v ?? false);
  static Future<bool> openExactSettings() => _call<bool>('openExactSettings').then((v) => v ?? false);

  static Future<T?> _call<T>(String method, [Object? args]) async {
    if (kIsWeb || !Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on MissingPluginException {
      return null;
    } on PlatformException catch (e) {
      debugPrint('MomentPopups.$method: ${e.message}');
      return null;
    }
  }
}
