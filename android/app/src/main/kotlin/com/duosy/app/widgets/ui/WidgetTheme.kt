package com.duosy.app.widgets.ui

import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.glance.GlanceTheme
import androidx.glance.unit.ColorProvider

/** Which widget a palette is for: a theme gives each its own tile colour. */
enum class WidgetTile { PHOTO, COUNTDOWN, PLANT, ALWAYS }

/** Colours of one widget: a flat [bg] with bold text and solid chips. */
data class WidgetPalette(
    val bg: ColorProvider,
    val text: ColorProvider,
    val textMuted: ColorProvider,
    /** Pills and the ring of a badge. */
    val chip: ColorProvider,
    val onChip: ColorProvider,
    /** The bright disc inside a badge. */
    val disc: ColorProvider,
    /** Material You: the colours change with the phone's wallpaper and dark mode. */
    val live: Boolean = false,
)

/**
 * Maps the `theme_id` widget key (see WidgetThemes in widget_contract.dart) to colours.
 * Keep in sync with `widgetPalettes` in lib/features/me/widget_previews.dart.
 */
object WidgetTheme {
    const val CLASSIC = "classic"
    const val BLUSH = "blush"
    const val MIDNIGHT = "midnight"
    const val MINT = "mint"
    const val SUNSET = "sunset"
    const val DYNAMIC = "dynamic"

    private fun tile(bg: Long, text: Long, muted: Long, chip: Long, onChip: Long, disc: Long) = WidgetPalette(
        bg = ColorProvider(Color(bg)),
        text = ColorProvider(Color(text)),
        textMuted = ColorProvider(Color(muted)),
        chip = ColorProvider(Color(chip)),
        onChip = ColorProvider(Color(onChip)),
        disc = ColorProvider(Color(disc)),
    )

    // Per theme: photo, countdown, plant, always (the order of WidgetTile).
    private val themes = mapOf(
        CLASSIC to listOf(
            tile(0xFFE9B9FB, 0xFF1D1B22, 0xFF5A4166, 0xFF1D1B22, 0xFFFFFFFF, 0xFFD6F078),
            tile(0xFFFF5A36, 0xFF1D1B22, 0xFF3D1A14, 0xFF1D1B22, 0xFFFFFFFF, 0xFFE9B9FB),
            tile(0xFFD6F078, 0xFF1D1B22, 0xFF4A5426, 0xFF1D1B22, 0xFFFFFFFF, 0xFFFF5A36),
            tile(0xFF232129, 0xFFFFFFFF, 0xFFA5A1B0, 0xFF3A3742, 0xFFFFFFFF, 0xFFE9B9FB),
        ),
        BLUSH to listOf(
            tile(0xFFFFC4D6, 0xFF3B0E1F, 0xFF7A3450, 0xFF3B0E1F, 0xFFFFE9F0, 0xFFFFEFD9),
            tile(0xFFFF7BA3, 0xFF3B0E1F, 0xFF4F1229, 0xFF3B0E1F, 0xFFFFE9F0, 0xFFFFC4D6),
            tile(0xFFFFEFD9, 0xFF3B0E1F, 0xFF7A4A52, 0xFF3B0E1F, 0xFFFFE9F0, 0xFFFF7BA3),
            tile(0xFF4A1026, 0xFFFFE9F0, 0xFFD79BB0, 0xFF6B2440, 0xFFFFE9F0, 0xFFFF7BA3),
        ),
        MIDNIGHT to listOf(
            tile(0xFF2A2A31, 0xFFFFFFFF, 0xFFA9A9B4, 0xFF43434D, 0xFFFFFFFF, 0xFFE9B9FB),
            tile(0xFF1B1B20, 0xFFDDF56B, 0xFFA9A9B4, 0xFF35353D, 0xFFFFFFFF, 0xFFDDF56B),
            tile(0xFF2F3A34, 0xFFFFFFFF, 0xFFAEBDB4, 0xFF1B1B20, 0xFFFFFFFF, 0xFFDDF56B),
            tile(0xFF1B1B20, 0xFFE9B9FB, 0xFFA9A9B4, 0xFF35353D, 0xFFFFFFFF, 0xFFE9B9FB),
        ),
        MINT to listOf(
            tile(0xFFBDE8CF, 0xFF0E2F27, 0xFF35614F, 0xFF0E2F27, 0xFFEFFBEF, 0xFFD8F27C),
            tile(0xFF12463A, 0xFFD8F27C, 0xFFA3CDB6, 0xFF0A2C24, 0xFFEFFBEF, 0xFFBDE8CF),
            tile(0xFFD8F27C, 0xFF0E2F27, 0xFF465A22, 0xFF0E2F27, 0xFFEFFBEF, 0xFFBDE8CF),
            tile(0xFFF6F2E3, 0xFF0E2F27, 0xFF5F6E62, 0xFF0E2F27, 0xFFEFFBEF, 0xFFBDE8CF),
        ),
        SUNSET to listOf(
            tile(0xFFFFD0A6, 0xFF2E1028, 0xFF704234, 0xFF2E1028, 0xFFFFF0E0, 0xFFFFD45E),
            tile(0xFFFF6B3D, 0xFF2E1028, 0xFF42122A, 0xFF2E1028, 0xFFFFF0E0, 0xFFFFD45E),
            tile(0xFFFFD45E, 0xFF2E1028, 0xFF68431F, 0xFF2E1028, 0xFFFFF0E0, 0xFFFF6B3D),
            tile(0xFF3A1533, 0xFFFFE7D1, 0xFFCFA0B5, 0xFF5B2A50, 0xFFFFF0E0, 0xFFFFD45E),
        ),
    )

    /** Must be called inside a [GlanceTheme] so `dynamic` resolves to Material You colours. */
    @Composable
    fun palette(themeId: String, tile: WidgetTile): WidgetPalette {
        val id = themeId.lowercase()
        if (id != DYNAMIC) return (themes[id] ?: themes.getValue(CLASSIC))[tile.ordinal]
        val c = GlanceTheme.colors
        val (bg, text) = when (tile) {
            WidgetTile.PHOTO -> c.secondaryContainer to c.onSecondaryContainer
            WidgetTile.COUNTDOWN -> c.primary to c.onPrimary
            WidgetTile.PLANT -> c.tertiaryContainer to c.onTertiaryContainer
            WidgetTile.ALWAYS -> c.widgetBackground to c.onSurface
        }
        return WidgetPalette(
            bg = bg,
            text = text,
            textMuted = if (tile == WidgetTile.ALWAYS) c.onSurfaceVariant else text,
            chip = c.inverseSurface,
            onChip = c.inverseOnSurface,
            disc = c.primaryContainer,
            live = true,
        )
    }
}
