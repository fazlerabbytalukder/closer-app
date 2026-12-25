import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// Times the way the phone shows its own clock.
bool get phoneUses24h => WidgetsBinding.instance.platformDispatcher.alwaysUse24HourFormat;

/// "5:48 PM", or "17:48" when the phone is set to 24-hour time.
String clockTime(DateTime at) => clockTimeAs(at, h24: phoneUses24h);

/// [clockTime] where there's no screen to ask (the app is closed): the phone's
/// setting comes from MomentPopups.uses24Hour there.
String clockTimeAs(DateTime at, {required bool h24}) => (h24 ? DateFormat.Hm() : DateFormat.jm()).format(at);

/// A date followed by its [clockTime]:
/// `dateAndTime('EEEE d MMMM yyyy', at)` → "Monday 30 November 2026, 5:48 PM".
String dateAndTime(String datePattern, DateTime at, {String separator = ', '}) =>
    '${DateFormat(datePattern).format(at)}$separator${clockTime(at)}';
