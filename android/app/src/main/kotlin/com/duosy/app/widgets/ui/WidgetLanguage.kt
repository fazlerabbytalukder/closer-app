package com.duosy.app.widgets.ui

import android.content.Context
import android.content.res.Configuration
import com.duosy.app.widgets.WidgetKeys
import com.duosy.app.widgets.str
import es.antonborri.home_widget.HomeWidgetGlanceState
import java.util.Locale

/**
 * This context with the app's own texts in the language the app is set to, which needn't be the
 * phone's. English until the app has said which (it does on every start).
 */
fun Context.inAppLanguage(state: HomeWidgetGlanceState): Context {
    val code = state.preferences.str(WidgetKeys.LANGUAGE).ifEmpty { "en" }
    // Arabic with the digits 0-9, like the app itself.
    val locale = Locale.forLanguageTag(if (code == "ar") "ar-u-nu-latn" else code)
    if (code != "ar" && resources.configuration.locales[0].language == locale.language) return this
    val config = Configuration(resources.configuration).apply { setLocale(locale) }
    return createConfigurationContext(config)
}

/** The language [this] has its texts in. */
val Context.language: Locale get() = resources.configuration.locales[0]

/** [n] in the language's own digits. */
fun Context.digits(n: Number): String = String.format(language, "%d", n.toLong())

private val RIGHT_TO_LEFT = Regex("[\\u0590-\\u08FF\\uFB1D-\\uFDFD\\uFE70-\\uFEFC]")

/**
 * [this] read in the direction of its own first letter, whatever the phone's: Arabic on an English
 * phone would otherwise have its words in the wrong order. Unchanged without such letters.
 */
fun String.inItsDirection(): String = if (RIGHT_TO_LEFT in this) "\u2068$this\u2069" else this
