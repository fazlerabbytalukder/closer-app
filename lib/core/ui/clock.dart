import 'package:closer_app/core/l10n/l10n.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Times the way the phone shows its own clock.
bool get phoneUses24h => WidgetsBinding.instance.platformDispatcher.alwaysUse24HourFormat;

/// "5:48 PM", or "17:48" when the phone is set to 24-hour time.
/// In [l10n]'s digits, if given.
String clockTime(DateTime at, [AppLocalizations? l10n]) => clockTimeAs(at, h24: phoneUses24h, l10n: l10n);

/// [clockTime] where there's no screen to ask (the app is closed): the phone's
/// setting comes from MomentPopups.uses24Hour there.
String clockTimeAs(DateTime at, {required bool h24, AppLocalizations? l10n}) {
  final locale = l10n?.dateLocale;
  return (h24 ? DateFormat.Hm(locale) : DateFormat.jm(locale)).format(at);
}

/// [clockTime] of a picked time. (Flutter's own `format(context)` goes by the
/// language: Bangla always got 24 hours.)
String timeOfDayText(TimeOfDay t, AppLocalizations l10n) => clockTime(DateTime(2026, 1, 1, t.hour, t.minute), l10n);

/// A date followed by its [clockTime]:
/// `dateAndTime('EEEE d MMMM yyyy', at)` → "Monday 30 November 2026, 5:48 PM".
String dateAndTime(String datePattern, DateTime at, {String separator = ', ', AppLocalizations? l10n}) =>
    '${(l10n ?? englishL10n).date(datePattern).format(at)}$separator${clockTime(at, l10n)}';
