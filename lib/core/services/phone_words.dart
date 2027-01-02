import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/notification_preview.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_moments/closer_moments.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Puts the app's language where the phone shows the app's words by itself:
/// the kinds of notification in its settings, and the alarm and pop-up
/// screens, which open without the app.
Future<void> applyLanguage(AppLocalizations l10n) async {
  await (await SharedPreferences.getInstance()).setString(NotificationPreviews.textKey, l10n.ntPrivatePreview);
  await NotificationService.instance.nameChannels(l10n);
  await MomentPopups.setWords(l10n.localeName, {for (final w in MomentPopups.words) w: l10n.content(w)});
}
