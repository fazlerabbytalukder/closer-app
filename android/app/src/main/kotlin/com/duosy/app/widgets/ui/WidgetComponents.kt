package com.duosy.app.widgets.ui

import android.appwidget.AppWidgetManager
import android.content.res.Configuration
import android.os.Build
import android.text.SpannableString
import android.text.Spanned
import android.text.style.ForegroundColorSpan
import android.util.TypedValue
import android.widget.RemoteViews
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.compositionLocalOf
import androidx.compose.runtime.remember
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.DpSize
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.ColorFilter
import androidx.glance.GlanceModifier
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.LocalGlanceId
import androidx.glance.LocalSize
import androidx.glance.action.Action
import androidx.glance.action.clickable
import androidx.glance.appwidget.AndroidRemoteViews
import androidx.glance.appwidget.GlanceAppWidgetManager
import androidx.glance.appwidget.LocalAppWidgetOptions
import androidx.glance.appwidget.appWidgetBackground
import androidx.glance.appwidget.cornerRadius
import androidx.glance.background
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.ContentScale
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.layout.wrapContentHeight
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextAlign
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider
import com.duosy.app.R
import es.antonborri.home_widget.HomeWidgetGlanceState

/** Responsive breakpoints shared by all widgets: S 2×2 (ROOMY on most phones), M 4×2, L 4×4. */
object WidgetSizes {
    val SMALL = DpSize(110.dp, 110.dp)
    val ROOMY = DpSize(140.dp, 150.dp)
    val MEDIUM = DpSize(250.dp, 110.dp)
    val ROOMY_MEDIUM = DpSize(250.dp, 150.dp)
    val LARGE = DpSize(250.dp, 250.dp)

    fun isWide(size: DpSize) = size.width >= MEDIUM.width
    fun isRoomy(size: DpSize) = size.height >= ROOMY.height
    fun isTall(size: DpSize) = size.height >= LARGE.height
}

private val rounded = Build.VERSION.SDK_INT >= Build.VERSION_CODES.S

/** Rounds [this] on Android 12+ (older versions can't clip RemoteViews). */
fun GlanceModifier.roundedIfSupported(radius: Dp): GlanceModifier = if (rounded) cornerRadius(radius) else this

/** Flat themed widget root, rounded with the system widget radius on Android 12+. */
@Composable
fun WidgetContainer(
    palette: WidgetPalette,
    onClick: Action?,
    padding: Dp = 12.dp,
    contentAlignment: Alignment = Alignment.TopStart,
    content: @Composable () -> Unit,
) {
    var modifier = GlanceModifier.fillMaxSize().appWidgetBackground()
    modifier = if (rounded) {
        modifier.background(palette.bg).cornerRadius(R.dimen.widget_corner_radius)
    } else {
        modifier.background(ImageProvider(R.drawable.widget_rounded_bg), colorFilter = ColorFilter.tint(palette.bg))
    }
    if (onClick != null) modifier = modifier.clickable(onClick)
    Box(modifier = modifier.padding(padding), contentAlignment = contentAlignment) {
        content()
    }
}

/** No edge around a photo that fills the widget; a thin one where it can't be rounded. */
val FullBleedPadding: Dp = if (rounded) 0.dp else 8.dp

/** Centered emoji + message used for empty / not-paired states. */
@Composable
fun WidgetMessage(
    palette: WidgetPalette,
    text: String,
    emoji: String? = null,
    textSize: TextUnit = 14.sp,
) {
    // Leaves room for the words in the lowest widget.
    val roomy = WidgetSizes.isRoomy(LocalSize.current)
    Column(
        modifier = GlanceModifier.fillMaxSize(),
        verticalAlignment = Alignment.CenterVertically,
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        if (!emoji.isNullOrEmpty()) {
            RingBadge(emoji, palette, size = if (roomy) 48.dp else 36.dp, emojiSize = if (roomy) 20.sp else 15.sp)
        }
        Text(
            text = text.inItsDirection(),
            modifier = GlanceModifier.fillMaxWidth().padding(top = if (roomy) 8.dp else 4.dp),
            maxLines = 3,
            style = TextStyle(
                color = palette.text,
                fontSize = fittedSp(textSize.value).sp,
                fontWeight = FontWeight.Bold,
                textAlign = TextAlign.Center,
            ),
        )
    }
}

/** Solid pill ("💕 Next date", "🔥 12"); [fixed] keeps its size with larger phone text. */
@Composable
fun Chip(
    text: String,
    palette: WidgetPalette,
    modifier: GlanceModifier = GlanceModifier,
    textSizeSp: Float = 11f,
    fixed: Boolean = false,
) {
    val size = if (fixed) textSizeSp / textGrowth() else fittedSp(textSizeSp)
    Box(
        modifier = modifier
            .background(ImageProvider(R.drawable.widget_pill), colorFilter = ColorFilter.tint(palette.chip))
            .padding(horizontal = 11.dp, vertical = 5.dp),
    ) {
        Text(
            text = text.inItsDirection(),
            maxLines = 1,
            style = TextStyle(color = palette.onChip, fontSize = size.sp, fontWeight = FontWeight.Bold),
        )
    }
}

/** How much larger than normal the phone's text is, at least 1. */
@Composable
fun textGrowth(): Float = LocalContext.current.resources.configuration.fontScale.coerceAtLeast(1f)

private val LocalRealSize = compositionLocalOf<DpSize?> { null }

/**
 * Lets [content] ask for its [realSize]. Read again with every new [state]: Glance itself keeps the
 * size a widget had when it started drawing.
 */
@Composable
fun WithRealSize(state: HomeWidgetGlanceState, content: @Composable () -> Unit) {
    val context = LocalContext.current
    val id = LocalGlanceId.current
    val options = remember(state) {
        val widgetId = runCatching { GlanceAppWidgetManager(context).getAppWidgetId(id) }.getOrNull()
        widgetId?.let { AppWidgetManager.getInstance(context).getAppWidgetOptions(it) }
    } ?: LocalAppWidgetOptions.current
    val portrait = context.resources.configuration.orientation != Configuration.ORIENTATION_LANDSCAPE
    val width = if (portrait) AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH else AppWidgetManager.OPTION_APPWIDGET_MAX_WIDTH
    val height = if (portrait) AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT else AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT
    val size = DpSize(options.getInt(width).dp, options.getInt(height).dp)
    CompositionLocalProvider(
        LocalRealSize provides size,
        LocalContext provides context.inAppLanguage(state),
        content = content,
    )
}

/** The widget's size on the home screen; [LocalSize] is only the nearest smaller layout's. */
@Composable
fun realSize(): DpSize {
    val least = LocalSize.current
    val real = LocalRealSize.current ?: return least
    return DpSize(maxOf(least.width, real.width), maxOf(least.height, real.height))
}

/** [sizeSp], growing with the phone's text size only where the widget is high enough for it. */
@Composable
fun fittedSp(sizeSp: Float): Float =
    if (realSize().height < WidgetSizes.ROOMY.height) sizeSp / textGrowth() else sizeSp

/** How many whole lines of [sizeSp] text fit in [space], from 1 to [max]. */
@Composable
fun linesIn(space: Dp, sizeSp: Int, max: Int): Int =
    (space.value / (fittedSp(sizeSp.toFloat()) * 1.22f * textGrowth())).toInt().coerceIn(1, max)

/** An emoji on a bright disc in a dark ring. It doesn't grow with the phone's text size: the disc doesn't either. */
@Composable
fun RingBadge(emoji: String, palette: WidgetPalette, size: Dp = 38.dp, emojiSize: TextUnit = 15.sp) {
    val fixedSize = emojiSize / textGrowth()
    Box(
        modifier = GlanceModifier.size(size)
            .background(ImageProvider(R.drawable.widget_disc), colorFilter = ColorFilter.tint(palette.chip)),
        contentAlignment = Alignment.Center,
    ) {
        Box(
            modifier = GlanceModifier.size(size * 0.76f)
                .background(ImageProvider(R.drawable.widget_disc), colorFilter = ColorFilter.tint(palette.disc)),
            contentAlignment = Alignment.Center,
        ) {
            Text(emoji, maxLines = 1, style = TextStyle(fontSize = fixedSize, textAlign = TextAlign.Center))
        }
    }
}

/** "Saw each other 3 h ago" and the part of it that stands out: "3 h ago" (empty: all of it). */
data class Since(val text: String, val value: String = "")

/**
 * [since] with its time in [strong] and the rest in [soft]; all [strong] without one, or when the
 * colours are [live]: a span's colour is fixed when drawn, so it would stay behind in dark mode.
 */
@Composable
fun SinceText(
    since: Since,
    strong: ColorProvider,
    soft: ColorProvider,
    sizeSp: Float,
    modifier: GlanceModifier = GlanceModifier,
    live: Boolean = false,
) {
    // The time is never broken over two lines.
    val whole = since.text.replace(since.value, since.value.replace(' ', '\u00A0')).inItsDirection()
    if (live) {
        Text(
            text = whole,
            modifier = modifier,
            maxLines = 3,
            style = TextStyle(color = strong, fontSize = sizeSp.sp, fontWeight = FontWeight.Bold),
        )
        return
    }
    val context = LocalContext.current
    val start = if (since.value.isEmpty()) -1 else whole.indexOf(since.value.replace(' ', '\u00A0'))
    val styled = SpannableString(whole)
    val base = if (start < 0) strong else soft
    if (start >= 0) {
        styled.setSpan(
            ForegroundColorSpan(strong.getColor(context).toArgb()),
            start,
            start + since.value.length,
            Spanned.SPAN_EXCLUSIVE_EXCLUSIVE,
        )
    }
    // Glance's own Text has one colour only.
    val views = RemoteViews(context.packageName, R.layout.widget_since_text).apply {
        setTextViewText(R.id.widget_since_text, styled)
        setTextColor(R.id.widget_since_text, base.getColor(context).toArgb())
        setTextViewTextSize(R.id.widget_since_text, TypedValue.COMPLEX_UNIT_SP, sizeSp)
    }
    // Without this it takes all the height there is.
    AndroidRemoteViews(remoteViews = views, modifier = modifier.wrapContentHeight())
}

/** Dark fade behind text laid over a photo. */
val ScrimModifier: GlanceModifier
    get() = GlanceModifier.background(ImageProvider(R.drawable.widget_scrim), contentScale = ContentScale.FillBounds)

/** White text over a photo scrim. */
val OnPhoto = ColorProvider(Color.White)
val OnPhotoMuted = ColorProvider(Color.White.copy(alpha = 0.82f))
