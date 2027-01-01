package com.duosy.app.widgets

import android.content.Context
import android.net.Uri
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.GlanceTheme
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.LocalSize
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.SizeMode
import androidx.glance.appwidget.provideContent
import androidx.glance.currentState
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.ContentScale
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxHeight
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.width
import androidx.glance.state.GlanceStateDefinition
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import com.duosy.app.MainActivity
import com.duosy.app.R
import com.duosy.app.widgets.ui.Chip
import com.duosy.app.widgets.ui.FullBleedPadding
import com.duosy.app.widgets.ui.OnPhoto
import com.duosy.app.widgets.ui.OnPhotoMuted
import com.duosy.app.widgets.ui.RingBadge
import com.duosy.app.widgets.ui.ScrimModifier
import com.duosy.app.widgets.ui.Since
import com.duosy.app.widgets.ui.SinceText
import com.duosy.app.widgets.ui.WidgetContainer
import com.duosy.app.widgets.ui.WidgetMessage
import com.duosy.app.widgets.ui.WidgetPalette
import com.duosy.app.widgets.ui.WidgetSizes
import com.duosy.app.widgets.ui.WidgetTheme
import com.duosy.app.widgets.ui.WidgetTile
import com.duosy.app.widgets.ui.WidgetUtils
import com.duosy.app.widgets.ui.WithRealSize
import com.duosy.app.widgets.ui.fittedSp
import com.duosy.app.widgets.ui.inItsDirection
import com.duosy.app.widgets.ui.linesIn
import com.duosy.app.widgets.ui.realSize
import com.duosy.app.widgets.ui.roundedIfSupported
import com.duosy.app.widgets.ui.textGrowth
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.actionStartActivity

/**
 * "Always with me": a memory photo of the day, a sweet line (or the partner's latest one-tap
 * message) and the time since you last met. S 2×2, M 4×2, L 4×4. Tap → closer://always.
 *
 * The time since you met is computed here from [WidgetKeys.LAST_MET_AT], so it stays right
 * between app launches (the periodic refresh worker redraws it).
 */
class AlwaysWithMeWidget : GlanceAppWidget() {

    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override val sizeMode: SizeMode = SizeMode.Responsive(
        setOf(WidgetSizes.SMALL, WidgetSizes.ROOMY, WidgetSizes.MEDIUM, WidgetSizes.LARGE),
    )

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            GlanceTheme {
                val state = currentState<HomeWidgetGlanceState>()
                WithRealSize(state) { Content(state) }
            }
        }
    }

    private data class State(
        val image: ImageProvider?,
        val partner: String,
        val message: String,
        val since: Since,
        val friends: Boolean,
    )

    /** A tap's line for its 24 h, then the day's line (with the app closed too). */
    private fun currentMessage(prefs: android.content.SharedPreferences): String {
        val until = prefs.long(WidgetKeys.ALWAYS_MESSAGE_UNTIL) ?: 0L
        val daily = prefs.str(WidgetKeys.ALWAYS_DAILY_LINE)
        return if (until in 1 until System.currentTimeMillis() && daily.isNotEmpty()) daily
        else prefs.str(WidgetKeys.ALWAYS_MESSAGE)
    }

    @Composable
    private fun Content(state: HomeWidgetGlanceState) {
        val context = LocalContext.current
        val prefs = state.preferences
        val size = LocalSize.current
        val palette = WidgetTheme.palette(prefs.themeId(), WidgetTile.ALWAYS)
        val onClick = actionStartActivity<MainActivity>(context, Uri.parse(WidgetLinks.ALWAYS))

        if (!prefs.bool(WidgetKeys.PAIRED)) {
            WidgetContainer(palette, onClick) {
                WidgetMessage(palette, context.getString(R.string.widget_not_paired), emoji = "💞")
            }
            return
        }

        val wide = WidgetSizes.isWide(size)
        val tall = WidgetSizes.isTall(size)
        val bitmap = WidgetUtils.decodeSampled(
            prefs.str(WidgetKeys.ALWAYS_PHOTO_PATH),
            if (wide && tall) 600 else 480,
        )
        val s = State(
            image = bitmap?.let { ImageProvider(it) },
            partner = prefs.str(WidgetKeys.PARTNER_NAME).ifEmpty { context.getString(R.string.widget_partner_fallback) },
            message = currentMessage(prefs),
            since = sinceLabel(context, prefs.long(WidgetKeys.LAST_MET_AT), prefs.isFriends()),
            friends = prefs.isFriends(),
        )

        WidgetContainer(palette, onClick, padding = if (wide) 9.dp else FullBleedPadding) {
            when {
                wide && tall -> LargeLayout(s, palette)
                wide -> MediumLayout(s, palette)
                else -> SmallLayout(s, palette)
            }
        }
    }

    /** Memory photo (or the badge in its place), optionally with the "since" line on a dark fade. */
    @Composable
    private fun Photo(s: State, palette: WidgetPalette, modifier: GlanceModifier, sinceOnPhoto: Boolean) {
        Box(modifier = modifier, contentAlignment = Alignment.Center) {
            if (s.image != null) {
                Image(
                    provider = s.image,
                    contentDescription = LocalContext.current.getString(R.string.widget_always_cd, s.partner),
                    contentScale = ContentScale.Crop,
                    modifier = GlanceModifier.fillMaxSize(),
                )
            } else {
                RingBadge(badge(s), palette, size = 84.dp, emojiSize = 36.sp)
            }
            if (sinceOnPhoto && s.image != null) {
                Column(modifier = GlanceModifier.fillMaxSize(), verticalAlignment = Alignment.Bottom) {
                    Box(modifier = ScrimModifier.fillMaxWidth().padding(start = 14.dp, end = 14.dp, top = 24.dp, bottom = 12.dp)) {
                        SinceText(s.since, OnPhoto, OnPhotoMuted, 15 / textGrowth(), GlanceModifier.fillMaxWidth())
                    }
                }
            }
        }
    }

    private fun badge(s: State) = if (s.friends) "👯" else "💞"

    @Composable
    private fun Message(s: State, palette: WidgetPalette, maxLines: Int, sizeSp: Int, modifier: GlanceModifier = GlanceModifier) {
        if (s.message.isEmpty()) return
        Text(
            text = "“${s.message}”".inItsDirection(),
            maxLines = maxLines,
            modifier = modifier,
            style = TextStyle(color = palette.text, fontSize = fittedSp(sizeSp.toFloat()).sp, fontWeight = FontWeight.Bold),
        )
    }

    private fun alwaysChip(s: State) = if (s.friends) R.string.widget_always_chip_friends else R.string.widget_always_chip

    @Composable
    private fun SmallLayout(s: State, palette: WidgetPalette) {
        if (s.image != null) {
            Photo(s, palette, GlanceModifier.fillMaxSize(), sinceOnPhoto = true)
            return
        }
        Column(modifier = GlanceModifier.fillMaxSize().padding(14.dp)) {
            val roomy = WidgetSizes.isRoomy(LocalSize.current)
            RingBadge(badge(s), palette, size = if (roomy) 36.dp else 28.dp, emojiSize = if (roomy) 15.sp else 12.sp)
            Spacer(GlanceModifier.defaultWeight())
            SinceText(
                s.since,
                palette.text,
                palette.textMuted,
                (if (roomy) 19 else 14) / textGrowth(),
                GlanceModifier.fillMaxWidth(),
                live = palette.live,
            )
        }
    }

    /** Photo left; "Always with me" chip, the sweet line and time since you met. */
    @Composable
    private fun MediumLayout(s: State, palette: WidgetPalette) {
        // What the chip and up to two lines of "since" leave.
        val space = realSize().height - 42.dp - (fittedSp(44f) * textGrowth()).dp
        Row(modifier = GlanceModifier.fillMaxSize()) {
            Photo(s, palette, GlanceModifier.fillMaxHeight().width(130.dp).roundedIfSupported(20.dp), sinceOnPhoto = false)
            Spacer(GlanceModifier.width(12.dp))
            Column(modifier = GlanceModifier.fillMaxHeight().defaultWeight().padding(top = 4.dp, bottom = 4.dp, end = 4.dp)) {
                Chip(LocalContext.current.getString(alwaysChip(s)), palette)
                Spacer(GlanceModifier.height(6.dp))
                Box(modifier = GlanceModifier.fillMaxWidth().defaultWeight()) {
                    Message(s, palette, maxLines = linesIn(space, 16, 3), sizeSp = 16)
                }
                SinceText(s.since, palette.text, palette.textMuted, fittedSp(12f), GlanceModifier.fillMaxWidth(), live = palette.live)
            }
        }
    }

    @Composable
    private fun LargeLayout(s: State, palette: WidgetPalette) {
        Column(modifier = GlanceModifier.fillMaxSize()) {
            Box(modifier = GlanceModifier.fillMaxWidth().defaultWeight()) {
                Photo(s, palette, GlanceModifier.fillMaxSize().roundedIfSupported(20.dp), sinceOnPhoto = true)
                Box(modifier = GlanceModifier.padding(8.dp)) {
                    Chip(LocalContext.current.getString(alwaysChip(s)), palette)
                }
            }
            Spacer(GlanceModifier.height(8.dp))
            Message(s, palette, maxLines = 3, sizeSp = 17, modifier = GlanceModifier.padding(horizontal = 4.dp))
            if (s.image == null) {
                Spacer(GlanceModifier.height(4.dp))
                SinceText(
                    s.since,
                    palette.text,
                    palette.textMuted,
                    13f,
                    GlanceModifier.fillMaxWidth().padding(horizontal = 4.dp),
                    live = palette.live,
                )
            }
        }
    }

    companion object {
        /** Mirrors AlwaysWithMe.sinceLabel in lib/core/services/always_with_me.dart. */
        fun sinceLabel(context: Context, lastMetAt: Long?, friends: Boolean, now: Long = System.currentTimeMillis()): Since {
            if (lastMetAt == null || lastMetAt <= 0L) return Since(context.getString(R.string.widget_always_unset))
            val minutes = (now - lastMetAt) / 60_000L
            return when {
                minutes < 60 -> Since(context.getString(if (friends) R.string.widget_always_now_friends else R.string.widget_always_now))
                minutes < 60 * 24 -> {
                    val value = context.getString(R.string.widget_always_hours_value, (minutes / 60).toInt())
                    Since(context.getString(R.string.widget_always_hours, value), value)
                }
                else -> {
                    val days = (minutes / (60 * 24)).toInt()
                    val value = context.resources.getQuantityString(R.plurals.widget_always_days_value, days, days)
                    Since(context.resources.getQuantityString(R.plurals.widget_always_days, days, value), value)
                }
            }
        }
    }
}

class AlwaysWithMeWidgetReceiver : DuosyWidgetReceiver() {
    override val glanceAppWidget = AlwaysWithMeWidget()
}
