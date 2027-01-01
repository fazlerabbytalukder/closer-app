package com.duosy.app.widgets

import android.content.Context
import android.net.Uri
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.GlanceTheme
import androidx.glance.LocalContext
import androidx.glance.LocalSize
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.SizeMode
import androidx.glance.appwidget.provideContent
import androidx.glance.currentState
import androidx.glance.layout.Alignment
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.width
import androidx.glance.state.GlanceStateDefinition
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextAlign
import androidx.glance.text.TextStyle
import com.duosy.app.MainActivity
import com.duosy.app.R
import com.duosy.app.widgets.ui.Chip
import com.duosy.app.widgets.ui.RingBadge
import com.duosy.app.widgets.ui.WidgetContainer
import com.duosy.app.widgets.ui.WidgetMessage
import com.duosy.app.widgets.ui.WidgetPalette
import com.duosy.app.widgets.ui.WidgetSizes
import com.duosy.app.widgets.ui.WidgetTheme
import com.duosy.app.widgets.ui.WidgetTile
import com.duosy.app.widgets.ui.WithRealSize
import com.duosy.app.widgets.ui.digits
import com.duosy.app.widgets.ui.fittedSp
import com.duosy.app.widgets.ui.inItsDirection
import com.duosy.app.widgets.ui.textGrowth
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.actionStartActivity
import java.time.LocalDate
import java.time.temporal.ChronoUnit

/** Days until the next countdown date. S 2×2, M 4×2. Tap → closer://countdowns. */
class CountdownWidget : GlanceAppWidget() {

    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override val sizeMode: SizeMode = SizeMode.Responsive(
        setOf(WidgetSizes.SMALL, WidgetSizes.ROOMY, WidgetSizes.MEDIUM, WidgetSizes.ROOMY_MEDIUM),
    )

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                val state = currentState<HomeWidgetGlanceState>()
                WithRealSize(state) { Content(state) }
            }
        }
    }

    @Composable
    private fun Content(state: HomeWidgetGlanceState) {
        val context = LocalContext.current
        val prefs = state.preferences
        val palette = WidgetTheme.palette(prefs.themeId(), WidgetTile.COUNTDOWN)
        val onClick = actionStartActivity<MainActivity>(context, Uri.parse(WidgetLinks.COUNTDOWNS))

        if (!prefs.bool(WidgetKeys.PAIRED)) {
            WidgetContainer(palette, onClick) {
                WidgetMessage(palette, context.getString(R.string.widget_not_paired), emoji = "💞")
            }
            return
        }

        // The first event passed while the app was closed: the next one.
        val first = daysUntil(prefs.str(WidgetKeys.COUNTDOWN_DATE))
        val useNext = first == null || first < 0
        val days = if (useNext) daysUntil(prefs.str(WidgetKeys.COUNTDOWN_NEXT_DATE)) else first
        if (days == null || days < 0) {
            WidgetContainer(palette, onClick) {
                WidgetMessage(palette, context.getString(R.string.widget_countdown_empty), emoji = "📅")
            }
            return
        }

        val friends = prefs.isFriends()
        val title = prefs.str(if (useNext) WidgetKeys.COUNTDOWN_NEXT_TITLE else WidgetKeys.COUNTDOWN_TITLE)
        val emoji = prefs.str(if (useNext) WidgetKeys.COUNTDOWN_NEXT_EMOJI else WidgetKeys.COUNTDOWN_EMOJI)
            .ifEmpty { if (friends) "🎉" else "💕" }
        val wide = WidgetSizes.isWide(LocalSize.current)
        val roomy = WidgetSizes.isRoomy(LocalSize.current)

        WidgetContainer(palette, onClick, padding = if (roomy) 14.dp else 12.dp) {
            when {
                days == 0L -> Today(palette, emoji, title, context)
                wide -> Row(
                    modifier = GlanceModifier.fillMaxSize(),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Column(modifier = GlanceModifier.defaultWeight()) {
                        val chip = if (friends) R.string.widget_countdown_chip_friends else R.string.widget_countdown_chip
                        Chip(context.getString(chip), palette)
                        Row(verticalAlignment = Alignment.Bottom) {
                            BigNumber(days, palette, if (roomy) 48 else 36)
                            Spacer(GlanceModifier.width(6.dp))
                            Text(
                                text = context.resources.getQuantityString(R.plurals.widget_days_unit, days.toInt()),
                                maxLines = 1,
                                modifier = GlanceModifier.padding(bottom = 9.dp),
                                style = TextStyle(color = palette.text, fontSize = fittedSp(16f).sp, fontWeight = FontWeight.Bold),
                            )
                        }
                        if (title.isNotEmpty()) Label(title, palette, TextAlign.Start, 14, maxLines = 1)
                    }
                    Spacer(GlanceModifier.width(12.dp))
                    RingBadge(emoji, palette, size = 72.dp, emojiSize = 30.sp)
                }
                else -> Column(modifier = GlanceModifier.fillMaxSize()) {
                    RingBadge(emoji, palette, size = if (roomy) 36.dp else 28.dp, emojiSize = if (roomy) 15.sp else 12.sp)
                    Spacer(GlanceModifier.defaultWeight())
                    BigNumber(days, palette, if (roomy) 60 else 32)
                    Label(daysLabel(context, days, title), palette, TextAlign.Start, if (roomy) 13 else 12, maxLines = 1)
                }
            }
        }
    }

    @Composable
    private fun BigNumber(days: Long, palette: WidgetPalette, sizeSp: Int) {
        // Big already: it doesn't grow with the phone's text size, so the words under it stay in view.
        val size = sizeSp / textGrowth()
        Text(
            text = LocalContext.current.digits(days),
            maxLines = 1,
            style = TextStyle(
                color = palette.text,
                fontSize = (if (days >= 1000) size * 0.7f else size).sp,
                fontWeight = FontWeight.Bold,
            ),
        )
    }

    @Composable
    private fun Label(text: String, palette: WidgetPalette, align: TextAlign, sizeSp: Int, maxLines: Int = 2) {
        Text(
            text = text.inItsDirection(),
            maxLines = maxLines,
            modifier = if (align == TextAlign.Center) GlanceModifier.fillMaxWidth() else GlanceModifier,
            style = TextStyle(color = palette.textMuted, fontSize = fittedSp(sizeSp.toFloat()).sp, fontWeight = FontWeight.Bold, textAlign = align),
        )
    }

    @Composable
    private fun Today(palette: WidgetPalette, emoji: String, title: String, context: Context) {
        Column(
            modifier = GlanceModifier.fillMaxSize(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalAlignment = Alignment.CenterHorizontally,
        ) {
            val roomy = WidgetSizes.isRoomy(LocalSize.current)
            RingBadge(emoji, palette, size = if (roomy) 48.dp else 36.dp, emojiSize = if (roomy) 20.sp else 15.sp)
            Spacer(GlanceModifier.height(if (roomy) 6.dp else 2.dp))
            Text(
                text = context.getString(R.string.widget_countdown_today).inItsDirection(),
                maxLines = 1,
                style = TextStyle(color = palette.text, fontSize = fittedSp(if (roomy) 22f else 18f).sp, fontWeight = FontWeight.Bold),
            )
            if (title.isNotEmpty()) Label(title, palette, TextAlign.Center, 13, maxLines = if (roomy) 2 else 1)
        }
    }

    companion object {
        /** Whole days from today (local) to [date] (yyyy-MM-dd); null if blank/invalid. */
        fun daysUntil(date: String, today: LocalDate = LocalDate.now()): Long? {
            if (date.isBlank()) return null
            return try {
                // Accept "yyyy-MM-dd" and tolerate a trailing time part ("yyyy-MM-ddTHH:mm...").
                ChronoUnit.DAYS.between(today, LocalDate.parse(date.trim().take(10)))
            } catch (_: Exception) {
                null
            }
        }

        /** "12 days to Paris" / "1 day to Paris" / "12 days left". */
        fun daysLabel(context: Context, days: Long, title: String): String {
            val n = days.toInt()
            return if (title.isEmpty()) {
                context.resources.getQuantityString(R.plurals.widget_days_left, n)
            } else {
                context.resources.getQuantityString(R.plurals.widget_days_to, n, title)
            }
        }
    }
}

class CountdownWidgetReceiver : DuosyWidgetReceiver() {
    override val glanceAppWidget = CountdownWidget()
}
