/// Contract between the Flutter app and the native Kotlin Glance widgets.
///
/// Flutter writes these keys with `HomeWidget.saveWidgetData` into the
/// `HomeWidgetPreferences` SharedPreferences file; the Kotlin widgets read
/// them (see `android/app/src/main/kotlin/com/duosy/app/widgets/
/// WidgetKeys.kt`, which must stay in sync with this file).
///
/// All values are stored as **String** (or Boolean where noted) so Kotlin
/// never has to guess between Int and Long. Timestamps are millis as String.
abstract final class WidgetKeys {
  /// Last completed write of widget data on this phone, not a server receipt.
  static const lastDataUpdateAt = 'last_data_update_at';

  /// Boolean. False → widgets show "Open Duosy to connect".
  static const paired = 'paired';
  static const partnerName = 'partner_name';

  /// The app's language ('en', 'bn', 'es'…): the widgets' own words are in it.
  static const language = 'language';

  /// 'couple' | 'friends'
  static const mode = 'mode';

  /// Absolute path of the partner's latest item thumbnail (JPEG/PNG,
  /// max ~600px) inside the app's files directory. Empty = none yet.
  static const latestPath = 'latest_path';

  /// 'photo' | 'note' | 'doodle'
  static const latestType = 'latest_type';
  static const latestCaption = 'latest_caption';
  static const latestSentAt = 'latest_sent_at';

  /// Show the heart badge until this time (millis). Empty = no badge.
  static const heartUntil = 'heart_until';

  /// Emoji of the partner's latest tap (a TapKind), shown in the badge.
  static const tapEmoji = 'tap_emoji';

  /// e.g. "😊 Happy" — optional line on medium/large widget.
  static const partnerMood = 'partner_mood';

  /// Widget theme id, see [WidgetThemes].
  static const themeId = 'theme_id';

  /// A theme tried after an ad, used instead of [themeId] until
  /// [trialThemeUntil] (millis). Both empty when there's no trial.
  static const trialThemeId = 'trial_theme_id';
  static const trialThemeUntil = 'trial_theme_until';

  /// Next countdown. All empty when there is none. Date is yyyy-MM-dd; the
  /// widget computes "days left" itself so it stays right after midnight.
  static const countdownTitle = 'countdown_title';
  static const countdownEmoji = 'countdown_emoji';
  static const countdownDate = 'countdown_date';

  /// The one after it, shown once the first has passed while the app is
  /// closed. Same format; all empty when there is none.
  static const countdownNextTitle = 'countdown_next_title';
  static const countdownNextEmoji = 'countdown_next_emoji';
  static const countdownNextDate = 'countdown_next_date';

  static const streakCount = 'streak_count';

  /// 0..8 (see Plant.milestones).
  static const plantStage = 'plant_stage';

  /// 'healthy' | 'wilted'
  static const plantHealth = 'plant_health';

  // "Always with me" widget.
  /// When you last met (millis). Empty = not set; the widget counts the
  /// time since itself so it stays right without the app.
  static const lastMetAt = 'last_met_at';

  /// Absolute path of today's memory photo. Empty = none.
  static const alwaysPhotoPath = 'always_photo_path';

  /// The romantic line of the day (or the partner's latest tap message).
  static const alwaysMessage = 'always_message';

  /// When a tap's message stops (millis; empty = it's the day's line), and
  /// the day's line shown after it: the widget swaps them itself, with the
  /// app closed.
  static const alwaysMessageUntil = 'always_message_until';
  static const alwaysDailyLine = 'always_daily_line';
}

/// Fully-qualified receiver class names of the Glance widgets.
abstract final class WidgetReceivers {
  static const partnerPhoto = 'com.duosy.app.widgets.PartnerPhotoWidgetReceiver';
  static const countdown = 'com.duosy.app.widgets.CountdownWidgetReceiver';
  static const plant = 'com.duosy.app.widgets.PlantWidgetReceiver';
  static const alwaysWithMe = 'com.duosy.app.widgets.AlwaysWithMeWidgetReceiver';

  static const all = [partnerPhoto, countdown, plant, alwaysWithMe];
}

/// Deep links fired by widget taps (home_widget launch intents).
abstract final class WidgetLinks {
  static const reply = 'closer://reply';
  static const countdowns = 'closer://countdowns';
  static const plant = 'closer://plant';
  static const always = 'closer://always';
}

/// Widget theme ids. Kotlin maps each to colours (WidgetTheme.kt).
abstract final class WidgetThemes {
  static const classic = 'classic';
  static const blush = 'blush';
  static const midnight = 'midnight';
  static const mint = 'mint';
  static const sunset = 'sunset';
  static const dynamic = 'dynamic';

  static const free = [classic, blush, dynamic];
  static const plus = [midnight, mint, sunset];
  static const all = [...free, ...plus];
}
