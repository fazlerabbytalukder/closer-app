package com.duosy.app.widgets

import android.content.Context
import android.graphics.Typeface
import android.net.Uri
import android.text.TextPaint
import android.text.TextUtils
import android.util.TypedValue
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.DpSize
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
import androidx.glance.text.TextAlign
import androidx.glance.text.TextStyle
import com.duosy.app.MainActivity
import com.duosy.app.R
import com.duosy.app.widgets.ui.Chip
import com.duosy.app.widgets.ui.FullBleedPadding
import com.duosy.app.widgets.ui.OnPhoto
import com.duosy.app.widgets.ui.RingBadge
import com.duosy.app.widgets.ui.ScrimModifier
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
import com.duosy.app.work.WidgetRefreshWorker
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.actionStartActivity

/**
 * Partner's latest photo / note / doodle: edge to edge with a "💌 Sam · 2m ago" pill (S), or
 * inset on the theme's tile beside or under who sent it (M, L). S 2×2, M 4×2, L 4×4. Tap → closer://reply.
 */
class PartnerPhotoWidget : GlanceAppWidget() {

    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override val sizeMode: SizeMode = SizeMode.Responsive(
        setOf(WidgetSizes.SMALL, WidgetSizes.ROOMY, WidgetSizes.MEDIUM, WidgetSizes.LARGE),
    )

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        // Make sure the heart badge disappears on time even if nothing else refreshes us.
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val heartUntil = prefs.long(WidgetKeys.HEART_UNTIL) ?: 0L
        val now = System.currentTimeMillis()
        if (heartUntil > now) WidgetRefreshWorker.scheduleHeartExpiry(context, heartUntil - now)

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
        val size = LocalSize.current
        val palette = WidgetTheme.palette(prefs.themeId(), WidgetTile.PHOTO)
        val onClick = actionStartActivity<MainActivity>(context, Uri.parse(WidgetLinks.REPLY))

        val partner = prefs.str(WidgetKeys.PARTNER_NAME)

        if (!prefs.bool(WidgetKeys.PAIRED)) {
            WidgetContainer(palette, onClick) {
                WidgetMessage(palette, context.getString(R.string.widget_not_paired), emoji = "💞")
            }
            return
        }

        val path = prefs.str(WidgetKeys.LATEST_PATH)
        val caption = prefs.str(WidgetKeys.LATEST_CAPTION)
        val type = prefs.str(WidgetKeys.LATEST_TYPE)
        val sentAt = prefs.long(WidgetKeys.LATEST_SENT_AT)

        val wide = WidgetSizes.isWide(size)
        val tall = WidgetSizes.isTall(size)
        val maxSide = when {
            wide && tall -> 600
            wide -> 400
            else -> 480 // fills the whole widget
        }
        val bitmap = WidgetUtils.decodeSampled(path, maxSide)

        if (bitmap == null && caption.isEmpty()) {
            val name = partner.ifEmpty { context.getString(R.string.widget_partner_fallback) }
            val friends = prefs.isFriends()
            val waiting = if (friends) R.string.widget_waiting_first_friends else R.string.widget_waiting_first
            WidgetContainer(palette, onClick) {
                WidgetMessage(palette, context.getString(waiting, name), emoji = if (friends) "📸" else "💌")
            }
            return
        }

        val item = Item(
            image = bitmap?.let { ImageProvider(it) },
            caption = caption,
            isNote = type == "note",
            partner = partner,
            time = WidgetUtils.relativeTime(context, sentAt),
            heart = (prefs.long(WidgetKeys.HEART_UNTIL) ?: 0L) > System.currentTimeMillis(),
            heartEmoji = prefs.str(WidgetKeys.TAP_EMOJI).ifEmpty { if (prefs.isFriends()) "✨" else "❤️" },
            mood = prefs.str(WidgetKeys.PARTNER_MOOD),
            friends = prefs.isFriends(),
            imageDescription = context.getString(
                R.string.widget_photo_cd,
                partner.ifEmpty { context.getString(R.string.widget_partner_fallback) },
            ),
        )

        WidgetContainer(palette, onClick, padding = if (wide) 9.dp else FullBleedPadding) {
            when {
                wide && tall -> LargeLayout(item, palette)
                wide -> MediumLayout(item, palette)
                else -> SmallLayout(item, palette, size)
            }
        }
    }

    private data class Item(
        val image: ImageProvider?,
        val caption: String,
        val isNote: Boolean,
        val partner: String,
        val time: String,
        val heart: Boolean,
        val heartEmoji: String,
        val mood: String,
        val friends: Boolean,
        val imageDescription: String,
    )

    /**
     * The photo, with the caption on a dark fade when [showCaption] and a
     * "💌 Sam · 2m ago" pill when [showFrom]. A text-only note becomes a big
     * quote on the tile instead.
     */
    @Composable
    private fun Media(
        item: Item,
        palette: WidgetPalette,
        modifier: GlanceModifier,
        showCaption: Boolean,
        showFrom: Boolean,
        noteMaxLines: Int,
    ) {
        Box(modifier = modifier) {
            if (item.image != null) {
                Image(
                    provider = item.image,
                    contentDescription = item.imageDescription,
                    contentScale = ContentScale.Crop,
                    modifier = GlanceModifier.fillMaxSize(),
                )
                val caption = showCaption && item.caption.isNotEmpty()
                Column(modifier = GlanceModifier.fillMaxSize(), verticalAlignment = Alignment.Bottom) {
                    Column(
                        modifier = (if (caption) ScrimModifier else GlanceModifier).fillMaxWidth()
                            .padding(start = 10.dp, end = 10.dp, top = 22.dp, bottom = 10.dp),
                        horizontalAlignment = Alignment.CenterHorizontally,
                    ) {
                        if (caption) {
                            Text(
                                text = item.caption.inItsDirection(),
                                maxLines = 2,
                                modifier = GlanceModifier.fillMaxWidth().padding(bottom = if (showFrom) 6.dp else 0.dp),
                                style = TextStyle(
                                    color = OnPhoto,
                                    fontSize = 14.sp,
                                    fontWeight = FontWeight.Bold,
                                    textAlign = if (showFrom) TextAlign.Center else TextAlign.Start,
                                ),
                            )
                        }
                        if (showFrom) Chip(fromLine(item), palette)
                    }
                }
            } else {
                NoteCard(item, palette, showFrom, noteMaxLines)
            }
            if (item.heart) {
                Box(modifier = GlanceModifier.fillMaxSize().padding(8.dp), contentAlignment = Alignment.TopEnd) {
                    RingBadge(item.heartEmoji, palette, size = 34.dp, emojiSize = 13.sp)
                }
            }
        }
    }

    /** Text-only note: a big quote signed by the partner. */
    @Composable
    private fun NoteCard(item: Item, palette: WidgetPalette, showFrom: Boolean, maxLines: Int) {
        val size = realSize()
        val wide = WidgetSizes.isWide(LocalSize.current)
        // The lowest widget has room for the words only.
        val signed = showFrom && size.height >= 140.dp
        val pill = if (signed) 18.dp + (fittedSp(14f) * textGrowth()).dp else 0.dp
        val space = size.height - (if (wide) 42.dp else 24.dp) - (fittedSp(30f) * textGrowth()).dp - pill
        Column(
            modifier = GlanceModifier.fillMaxSize().padding(12.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text("❝", style = TextStyle(color = palette.textMuted, fontSize = fittedSp(24f).sp, fontWeight = FontWeight.Bold))
            Text(
                text = item.caption.inItsDirection(),
                maxLines = linesIn(space, 17, maxLines),
                style = TextStyle(color = palette.text, fontSize = fittedSp(17f).sp, fontWeight = FontWeight.Bold),
            )
            if (signed) {
                Spacer(GlanceModifier.height(8.dp))
                Chip(fromLine(item, edges = if (wide) 68 else 50), palette)
            }
        }
    }

    /**
     * "💌 Sam · 2m ago" ("👋 Sam" for best friends). When it can't all fit, the
     * emoji goes and then the end of the name, never the time.
     */
    @Composable
    private fun fromLine(item: Item, edges: Int = 50): String {
        val metrics = LocalContext.current.resources.displayMetrics
        val paint = TextPaint().apply {
            textSize = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, fittedSp(11f), metrics)
            typeface = Typeface.DEFAULT_BOLD
        }
        val emoji = if (item.friends) "👋 " else "💌 "
        val time = if (item.time.isEmpty()) "" else " · ${item.time}"
        if (item.partner.isEmpty()) return emoji + item.time
        // Less the pill's own [edges] and those around it.
        val room = (realSize().width.value - edges) * metrics.density
        fun name(beside: String): String =
            TextUtils.ellipsize(item.partner, paint, room - paint.measureText(beside), TextUtils.TruncateAt.END).toString()
        fun good(name: String) = name == item.partner || name.length >= 5

        name(emoji + time).let { if (good(it)) return emoji + it + time }
        name(time).let { if (good(it) || item.time.isEmpty()) return it + time }
        return emoji + item.time
    }

    @Composable
    private fun SmallLayout(item: Item, palette: WidgetPalette, size: DpSize) {
        Media(
            item,
            palette,
            GlanceModifier.fillMaxSize(),
            showCaption = WidgetSizes.isRoomy(size),
            showFrom = true,
            noteMaxLines = 3,
        )
    }

    /** Photo on the left; "From Sam" pill, caption and mood on the tile. */
    @Composable
    private fun MediumLayout(item: Item, palette: WidgetPalette) {
        if (item.image == null) {
            Media(item, palette, GlanceModifier.fillMaxSize(), showCaption = false, showFrom = true, noteMaxLines = 3)
            return
        }
        // What the pill and the line under the caption leave.
        val space = realSize().height - 44.dp - (fittedSp(28f) * textGrowth()).dp
        Row(modifier = GlanceModifier.fillMaxSize()) {
            Media(
                item,
                palette,
                GlanceModifier.fillMaxHeight().width(130.dp).roundedIfSupported(20.dp),
                showCaption = false,
                showFrom = false,
                noteMaxLines = 3,
            )
            Spacer(GlanceModifier.width(12.dp))
            Column(modifier = GlanceModifier.fillMaxHeight().defaultWeight().padding(top = 4.dp, bottom = 4.dp, end = 4.dp)) {
                Chip("${if (item.friends) "👋" else "💕"} ${LocalContext.current.getString(R.string.widget_from, item.partner)}", palette)
                Spacer(GlanceModifier.height(8.dp))
                Box(modifier = GlanceModifier.fillMaxWidth().defaultWeight()) {
                    Text(
                        text = item.caption.ifEmpty { LocalContext.current.getString(R.string.widget_thinking) }.inItsDirection(),
                        maxLines = linesIn(space, 17, 3),
                        style = TextStyle(color = palette.text, fontSize = fittedSp(17f).sp, fontWeight = FontWeight.Bold),
                    )
                }
                Text(
                    text = listOf(item.mood, item.time).filter { it.isNotEmpty() }.joinToString(" · ").inItsDirection(),
                    maxLines = 1,
                    style = TextStyle(color = palette.textMuted, fontSize = fittedSp(12f).sp, fontWeight = FontWeight.Medium),
                )
            }
        }
    }

    /** Who sent it on top, like a contact card, and the big photo under it. */
    @Composable
    private fun LargeLayout(item: Item, palette: WidgetPalette) {
        Column(modifier = GlanceModifier.fillMaxSize()) {
            Row(modifier = GlanceModifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                RingBadge(if (item.friends) "👋" else "💌", palette, size = 46.dp, emojiSize = 19.sp)
                Spacer(GlanceModifier.width(10.dp))
                Column(modifier = GlanceModifier.defaultWeight()) {
                    Text(
                        text = item.partner,
                        maxLines = 1,
                        style = TextStyle(color = palette.text, fontSize = 18.sp, fontWeight = FontWeight.Bold),
                    )
                    Text(
                        text = listOf(item.mood, item.time).filter { it.isNotEmpty() }.joinToString(" · ").inItsDirection(),
                        maxLines = 1,
                        style = TextStyle(color = palette.textMuted, fontSize = fittedSp(12f).sp, fontWeight = FontWeight.Medium),
                    )
                }
            }
            Spacer(GlanceModifier.height(9.dp))
            Media(
                item,
                palette,
                GlanceModifier.fillMaxWidth().defaultWeight().roundedIfSupported(20.dp),
                showCaption = true,
                showFrom = false,
                noteMaxLines = 8,
            )
        }
    }

    companion object {
        /** SharedPreferences file written by home_widget. */
        const val PREFS = "HomeWidgetPreferences"
    }
}

class PartnerPhotoWidgetReceiver : DuosyWidgetReceiver() {
    override val glanceAppWidget = PartnerPhotoWidget()
}
