package com.duosy.app.widgets

import android.content.SharedPreferences

/**
 * Mirror of `lib/core/services/widget_contract.dart` (WidgetKeys). Keep in sync.
 *
 * Flutter writes these with `HomeWidget.saveWidgetData` into the
 * `HomeWidgetPreferences` SharedPreferences file. Every value is a String except
 * [PAIRED] (Boolean). Timestamps are epoch millis stored as String.
 */
object WidgetKeys {
    const val LAST_DATA_UPDATE_AT = "last_data_update_at"
    const val PAIRED = "paired"
    const val PARTNER_NAME = "partner_name"
    const val MODE = "mode"

    const val LATEST_PATH = "latest_path"
    const val LATEST_TYPE = "latest_type"
    const val LATEST_CAPTION = "latest_caption"
    const val LATEST_SENT_AT = "latest_sent_at"
    const val HEART_UNTIL = "heart_until"
    const val TAP_EMOJI = "tap_emoji"
    const val PARTNER_MOOD = "partner_mood"

    const val THEME_ID = "theme_id"
    const val TRIAL_THEME_ID = "trial_theme_id"
    const val TRIAL_THEME_UNTIL = "trial_theme_until"

    const val COUNTDOWN_TITLE = "countdown_title"
    const val COUNTDOWN_EMOJI = "countdown_emoji"
    const val COUNTDOWN_DATE = "countdown_date"
    const val COUNTDOWN_NEXT_TITLE = "countdown_next_title"
    const val COUNTDOWN_NEXT_EMOJI = "countdown_next_emoji"
    const val COUNTDOWN_NEXT_DATE = "countdown_next_date"

    const val STREAK_COUNT = "streak_count"
    const val PLANT_STAGE = "plant_stage"
    const val PLANT_HEALTH = "plant_health"

    /** The app's language ("en", "bn", "es"…); see WidgetLanguage.kt. */
    const val LANGUAGE = "language"

    const val LAST_MET_AT = "last_met_at"
    const val ALWAYS_PHOTO_PATH = "always_photo_path"
    const val ALWAYS_MESSAGE = "always_message"
    const val ALWAYS_MESSAGE_UNTIL = "always_message_until"
    const val ALWAYS_DAILY_LINE = "always_daily_line"
}

/** Mirror of WidgetLinks in widget_contract.dart. */
object WidgetLinks {
    const val REPLY = "closer://reply"
    const val COUNTDOWNS = "closer://countdowns"
    const val PLANT = "closer://plant"
    const val ALWAYS = "closer://always"
}

/** Best friends, not a couple: no hearts for two. */
internal fun SharedPreferences.isFriends(): Boolean = str(WidgetKeys.MODE) == "friends"

/**
 * Defensive readers: the contract says Strings, but never crash the widget if a
 * value arrives with another type (e.g. an Int/Long/Boolean from an older build).
 */
/** The theme to draw: one tried after an ad until it runs out, else the saved one. */
internal fun SharedPreferences.themeId(): String {
    val trial = str(WidgetKeys.TRIAL_THEME_ID)
    val until = long(WidgetKeys.TRIAL_THEME_UNTIL) ?: 0L
    return if (trial.isNotEmpty() && until > System.currentTimeMillis()) trial else str(WidgetKeys.THEME_ID)
}

internal fun SharedPreferences.str(key: String): String {
    val v = all[key] ?: return ""
    return v.toString().trim()
}

internal fun SharedPreferences.long(key: String): Long? = when (val v = all[key]) {
    is Number -> v.toLong()
    is String -> v.trim().toLongOrNull() ?: v.trim().toDoubleOrNull()?.toLong()
    else -> null
}

internal fun SharedPreferences.int(key: String): Int? = long(key)?.toInt()

internal fun SharedPreferences.bool(key: String): Boolean = when (val v = all[key]) {
    is Boolean -> v
    is String -> v.equals("true", ignoreCase = true) || v == "1"
    is Number -> v.toInt() != 0
    else -> false
}
