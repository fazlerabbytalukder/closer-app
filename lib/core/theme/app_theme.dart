import 'package:closer_app/core/models/models.dart';
import 'package:material_ui/material_ui.dart';

/// Brand tokens from the Duosy Figma file: violet primary, candy pink and
/// mint accents, lavender page background, deep indigo night mode.
abstract final class Brand {
  // Primary violet scale (the old "blue" names are kept so call sites follow).
  static const blue50 = Color(0xFFEFE9FF);
  static const blue100 = Color(0xFFC6B6FF);
  static const blue300 = Color(0xFFA98BFF);
  static const blue500 = Color(0xFF6A3DF0);
  static const blue700 = Color(0xFF4A22C4);

  /// Primary button gradient.
  static const royalLight = Color(0xFF8A4DFF);
  static const royal = Color(0xFF6A3DF0);

  /// Hero gradient (Figma: #3D4BFF → #7A45F0 → #E45CB0).
  static const heroStart = Color(0xFF7A45F0);
  static const cyan = Color(0xFF5FE0C8);

  static const blue = blue500;
  static const blueTint = blue50;
  static const pink = Color(0xFFFF5C9E);
  static const pinkTint = Color(0xFFFFE3F0);
  static const purple = Color(0xFF6A3DF0);
  static const purpleTint = Color(0xFFEFE9FF);
  static const mint = Color(0xFF8CF0DA);
  static const green = Color(0xFF1FAF9F);
  static const greenTint = Color(0xFFDDFBF4);
  static const amber = Color(0xFFFFB347);

  // Legacy names, re-pointed at the new palette so older call sites follow.
  static const lavender = blue50;
  static const indigo = blue500;
  static const indigoDeep = blue700;
  static const peach = Color(0xFFFFD9C4);

  static const ink = Color(0xFF1E1B3A);
  static const grey700 = Color(0xFF5A5380);
  static const grey500 = Color(0xFF8A84A8);
  static const grey200 = Color(0xFFE6E0F5);
  static const grey100 = Color(0xFFF5F1FF);

  /// Light page background.
  static const cream = Color(0xFFFBF8FF);

  // Dark mode (Figma onboarding #17142E with #2A2659 tiles).
  static const darkBg = Color(0xFF17142E);
  static const darkSurface = Color(0xFF221E42);
  static const darkSurfaceHigh = Color(0xFF2A2659);
}

/// 8-pt spacing scale.
abstract final class Space {
  static const xs = 4.0;
  static const s = 8.0;
  static const m = 16.0;
  static const l = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;
}

abstract final class Radii {
  static const card = 20.0;
  static const tile = 16.0;
  static const small = 12.0;

  /// Buttons and text fields.
  static const control = 12.0;
}

/// Soft, blue-tinted elevation used by cards and tiles in light mode.
abstract final class Shadows {
  static const card = [BoxShadow(color: Color(0x1F6A3DF0), blurRadius: 24, offset: Offset(0, 8))];
  static const soft = [BoxShadow(color: Color(0x146A3DF0), blurRadius: 12, offset: Offset(0, 4))];
}

/// Brand colours that Material's ColorScheme does not cover. Couple mode
/// leans pink, friends mode blue/purple — swap the extension by mode.
@immutable
class CloserColors extends ThemeExtension<CloserColors> {
  const CloserColors({
    required this.accent,
    required this.accentTint,
    required this.secondary,
    required this.secondaryTint,
    required this.plant,
    required this.plantTint,
    required this.card,
    required this.muted,
    required this.gradient,
  });

  factory CloserColors.forMode(PairMode mode, Brightness b) {
    final dark = b == Brightness.dark;
    final couple = mode == PairMode.couple;
    final accent = couple ? Brand.pink : Brand.purple;
    const secondary = Brand.blue;
    return CloserColors(
      accent: accent,
      accentTint: dark ? accent.withValues(alpha: 0.18) : (couple ? Brand.pinkTint : Brand.purpleTint),
      secondary: secondary,
      secondaryTint: dark ? secondary.withValues(alpha: 0.18) : Brand.blueTint,
      plant: Brand.green,
      plantTint: dark ? Brand.green.withValues(alpha: 0.18) : Brand.greenTint,
      card: dark ? Brand.darkSurface : Colors.white,
      muted: dark ? const Color(0xFFC6B6FF) : Brand.grey700,
      gradient: couple ? const [Color(0xFF7B5CFF), Color(0xFFFF4F9A)] : const [Color(0xFF3D4BFF), Brand.heroStart],
    );
  }

  final Color accent;
  final Color accentTint;
  final Color secondary;
  final Color secondaryTint;
  final Color plant;
  final Color plantTint;
  final Color card;
  final Color muted;
  final List<Color> gradient;

  @override
  CloserColors copyWith({
    Color? accent,
    Color? accentTint,
    Color? secondary,
    Color? secondaryTint,
    Color? plant,
    Color? plantTint,
    Color? card,
    Color? muted,
    List<Color>? gradient,
  }) => CloserColors(
    accent: accent ?? this.accent,
    accentTint: accentTint ?? this.accentTint,
    secondary: secondary ?? this.secondary,
    secondaryTint: secondaryTint ?? this.secondaryTint,
    plant: plant ?? this.plant,
    plantTint: plantTint ?? this.plantTint,
    card: card ?? this.card,
    muted: muted ?? this.muted,
    gradient: gradient ?? this.gradient,
  );

  @override
  CloserColors lerp(CloserColors? other, double t) {
    if (other == null) return this;
    return CloserColors(
      accent: Color.lerp(accent, other.accent, t)!,
      accentTint: Color.lerp(accentTint, other.accentTint, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryTint: Color.lerp(secondaryTint, other.secondaryTint, t)!,
      plant: Color.lerp(plant, other.plant, t)!,
      plantTint: Color.lerp(plantTint, other.plantTint, t)!,
      card: Color.lerp(card, other.card, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      gradient: [for (var i = 0; i < gradient.length; i++) Color.lerp(gradient[i], other.gradient[i], t)!],
    );
  }
}

extension CloserThemeX on BuildContext {
  CloserColors get cc => Theme.of(this).extension<CloserColors>()!;
  ColorScheme get cs => Theme.of(this).colorScheme;
  TextTheme get tt => Theme.of(this).textTheme;

  /// Arabic is read from right to left.
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  /// How much bigger than normal the phone shows body text. Android grows
  /// small text more than big text, so scale the room for a line by this,
  /// not by handing its width to the text scaler.
  double get textGrowth => MediaQuery.textScalerOf(this).scale(14) / 14;
}

abstract final class AppTheme {
  /// Body font: Nunito, regular for body text, bold for titles and buttons, semibold for small labels.
  static const fontFamily = 'Nunito';

  /// Heading font (Fredoka, variable) for titles and big numbers, drawn at
  /// medium weight ([displayVariations]) so headings stay soft.
  /// Nunito where Fredoka lacks letters ([useHeadingFontFor]).
  static String get displayFamily => _displayFamily;
  static String _displayFamily = 'Fredoka';

  /// Call before [build] whenever the language may have changed. Fredoka has
  /// no ğ, ş, İ and hardly any Vietnamese letters, and headings with single
  /// letters from another font look broken; Nunito has them all.
  static void useHeadingFontFor(String languageCode) =>
      _displayFamily = const {'tr', 'vi'}.contains(languageCode) ? fontFamily : 'Fredoka';

  /// Fredoka's weight axis for every heading style.
  static const displayVariations = [FontVariation('wght', 500)];

  /// Emoji come from the bundled Noto Color Emoji, not the phone: Android 17
  /// ships its emoji font as sbix bitmaps, which Flutter draws as blanks.
  /// The bundled font is the vector (COLRv1) build: the bitmap (CBDT) build
  /// also drew blanks where the ARM app runs translated (x86 emulators).
  static const emojiFallback = ['NotoColorEmoji'];

  /// Date/time picker buttons: a matching pair of 44px pills (lavender
  /// Cancel, violet OK), at least 96 wide so a short "OK" never squeezes
  /// into a circle. The pickers only pad their button row by 8px, so each
  /// pill draws its own outer margin: together with that 8px it leaves 20px
  /// to the dialog's bottom and right edges, clear of the rounded corner.
  ///
  /// The margin lives in the button's shape ([_InsetStadium]) rather than
  /// in a padded background: the button clips to its shape, and a full-size
  /// stadium clipped the ends of a smaller pill drawn inside it.
  static ButtonStyle _pickerPill(
    TextTheme text, {
    required Color color,
    required Color pressed,
    required Color foreground,
    required EdgeInsetsDirectional margin,
  }) =>
      TextButton.styleFrom(
        foregroundColor: foreground,
        textStyle: text.labelLarge,
        shape: _InsetStadium(margin),
        // Label centred in the pill, not in the whole button.
        padding: margin.add(const EdgeInsets.symmetric(horizontal: 22)),
        minimumSize: Size(96 + margin.horizontal, 44 + margin.vertical),
        maximumSize: Size(double.infinity, 44 + margin.vertical),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        splashFactory: NoSplash.splashFactory,
        overlayColor: Colors.transparent,
        elevation: 0,
      ).copyWith(
        backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.pressed) ? pressed : color),
      );

  /// [inPaddedDialog]: the time picker pads its whole content by itself
  /// ([_timePickerPadding]) and has a fixed height. Its pills carry 16px
  /// above and below: the space above keeps them clear of the clock dial,
  /// and keeping it even keeps them level with the keyboard icon beside
  /// them. The date picker's bottom-only margin there left a gap under the
  /// buttons and squeezed the dial into them.
  static ButtonStyle _pickerCancel(TextTheme text, bool dark, {bool inPaddedDialog = false}) => _pickerPill(
    text,
    color: dark ? Brand.royal.withValues(alpha: 0.22) : Brand.blue50,
    pressed: dark ? Brand.royal.withValues(alpha: 0.32) : const Color(0xFFE2D9FF),
    foreground: dark ? Colors.white : Brand.royal,
    margin: inPaddedDialog
        ? const EdgeInsetsDirectional.symmetric(vertical: 16)
        : const EdgeInsetsDirectional.only(bottom: 12),
  );

  static ButtonStyle _pickerConfirm(TextTheme text, {bool inPaddedDialog = false}) => _pickerPill(
    text,
    color: Brand.royal,
    pressed: Brand.blue700,
    foreground: Colors.white,
    margin: inPaddedDialog
        ? const EdgeInsetsDirectional.symmetric(vertical: 16)
        : const EdgeInsetsDirectional.only(end: 12, bottom: 12),
  );

  /// Time picker content padding: Flutter's 24 on top and sides, none at
  /// the bottom because the pills carry their own 16px under them.
  /// The clock dial shrinks to fit the space that's left.
  static const _timePickerPadding = EdgeInsets.fromLTRB(24, 24, 24, 0);

  static ThemeData build(Brightness brightness, PairMode mode) {
    final dark = brightness == Brightness.dark;
    final cc = CloserColors.forMode(mode, brightness);
    final scheme = ColorScheme.fromSeed(seedColor: Brand.blue, brightness: brightness).copyWith(
      primary: dark ? Brand.blue300 : Brand.indigo,
      onPrimary: Colors.white,
      primaryContainer: dark ? const Color(0xFF332A6E) : Brand.blue50,
      onPrimaryContainer: dark ? Brand.blue100 : Brand.royal,
      secondary: cc.accent,
      onSecondary: Colors.white,
      surface: dark ? Brand.darkBg : Brand.cream,
      onSurface: dark ? const Color(0xFFF7F4FF) : Brand.ink,
      onSurfaceVariant: dark ? Brand.blue100 : Brand.grey700,
      surfaceContainerLowest: dark ? Brand.darkBg : Colors.white,
      surfaceContainerLow: dark ? Brand.darkSurface : Colors.white,
      surfaceContainer: dark ? Brand.darkSurface : Brand.grey100,
      surfaceContainerHigh: dark ? Brand.darkSurfaceHigh : Brand.grey200,
      outline: dark ? const Color(0xFF433C7A) : const Color(0xFFD3CBEA),
      outlineVariant: dark ? const Color(0xFF2F2A5C) : Brand.grey200,
      error: const Color(0xFFEF4444),
    );

    // Figma type: Fredoka 600 for headings, titles and big numbers; Nunito
    // 600-800 for everything else (rows and buttons 800, descriptions 600-700).
    final display = AppTheme.displayFamily;
    const body = AppTheme.fontFamily;
    final base = TextTheme(
      displayLarge: TextStyle(
        fontFamily: display,
        fontVariations: AppTheme.displayVariations,
        fontSize: 56,
        fontWeight: FontWeight.w600,
        height: 1.05,
      ),
      displayMedium: TextStyle(
        fontFamily: display,
        fontVariations: AppTheme.displayVariations,
        fontSize: 44,
        fontWeight: FontWeight.w600,
        height: 1.1,
      ),
      displaySmall: TextStyle(
        fontFamily: display,
        fontVariations: AppTheme.displayVariations,
        fontSize: 32,
        fontWeight: FontWeight.w600,
        height: 1.15,
      ),
      headlineLarge: TextStyle(
        fontFamily: display,
        fontVariations: AppTheme.displayVariations,
        fontSize: 30,
        fontWeight: FontWeight.w600,
        height: 1.15,
      ),
      headlineMedium: TextStyle(
        fontFamily: display,
        fontVariations: AppTheme.displayVariations,
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.15,
      ),
      headlineSmall: TextStyle(
        fontFamily: display,
        fontVariations: AppTheme.displayVariations,
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.2,
      ),
      titleLarge: TextStyle(
        fontFamily: display,
        fontVariations: AppTheme.displayVariations,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.25,
      ),
      titleMedium: TextStyle(
        fontFamily: display,
        fontVariations: AppTheme.displayVariations,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      titleSmall: const TextStyle(fontFamily: body, fontSize: 15, fontWeight: FontWeight.w700, height: 1.3),
      bodyLarge: const TextStyle(fontFamily: body, fontSize: 16, fontWeight: FontWeight.w400, height: 1.45),
      bodyMedium: const TextStyle(fontFamily: body, fontSize: 14, fontWeight: FontWeight.w400, height: 1.45),
      bodySmall: const TextStyle(fontFamily: body, fontSize: 12, fontWeight: FontWeight.w400, height: 1.4),
      labelLarge: const TextStyle(fontFamily: body, fontSize: 16, fontWeight: FontWeight.w700),
      labelMedium: const TextStyle(fontFamily: body, fontSize: 14, fontWeight: FontWeight.w600),
      labelSmall: const TextStyle(fontFamily: body, fontSize: 12, fontWeight: FontWeight.w600),
    );
    const controlShape = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(Radii.control)));
    final text = base.apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
      fontFamilyFallback: emojiFallback,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      fontFamilyFallback: emojiFallback,
      textTheme: text,
      scaffoldBackgroundColor: scheme.surface,
      extensions: [cc],
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: text.headlineSmall?.copyWith(fontSize: 21),
      ),
      cardTheme: CardThemeData(
        color: cc.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.card)),
      ),
      // Same as the design system's PillButton: solid violet pill, bold
      // white label, no sheen, pale lavender when disabled.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 52),
          shape: const StadiumBorder(),
          backgroundColor: Brand.royal,
          foregroundColor: Colors.white,
          disabledBackgroundColor: dark ? Brand.royal.withValues(alpha: 0.3) : const Color(0xFFDCD3FB),
          disabledForegroundColor: dark ? Colors.white.withValues(alpha: 0.5) : const Color(0xFF8C7BD6),
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          elevation: 0,
        ),
      ),
      // Secondary: the lavender pill with a violet label (no outline).
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 52),
          shape: const StadiumBorder(),
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          foregroundColor: dark ? Brand.blue100 : Brand.royal,
          backgroundColor: dark ? Brand.royal.withValues(alpha: 0.18) : Brand.blue50,
          side: BorderSide.none,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 44),
          shape: const StadiumBorder(),
          foregroundColor: dark ? Brand.blue100 : scheme.primary,
          textStyle: text.labelMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(shape: controlShape)),
      // Same as softFieldDecoration: white, 16px corners, a faint outline
      // and a violet one when focused.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cc.card,
        hintStyle: text.bodyMedium?.copyWith(color: cc.muted),
        counterStyle: text.labelSmall?.copyWith(color: cc.muted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.primary, width: 1.6),
        ),
      ),
      // Lavender pills; solid violet with a white label when chosen.
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        side: BorderSide.none,
        backgroundColor: dark ? Brand.royal.withValues(alpha: 0.18) : Brand.blue50,
        selectedColor: Brand.royal,
        checkmarkColor: Colors.white,
        labelStyle: text.labelMedium?.copyWith(
          color: WidgetStateColor.resolveWith(
            (s) => s.contains(WidgetState.selected) ? Colors.white : (dark ? Colors.white : Brand.royal),
          ),
        ),
        secondaryLabelStyle: text.labelMedium?.copyWith(color: Colors.white),
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.small)),
        titleTextStyle: text.titleSmall,
        subtitleTextStyle: text.bodySmall?.copyWith(color: cc.muted),
        iconColor: scheme.primary,
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 1, space: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.primaryContainer,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cc.card,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: dark ? Colors.white24 : const Color(0xFFDCD3FB),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cc.card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: text.headlineSmall?.copyWith(fontSize: 21),
        contentTextStyle: text.bodyMedium?.copyWith(color: cc.muted, height: 1.45),
      ),
      // Date picker in the Duosy style: white card, violet header, bold
      // days, solid violet selected day, pink ring on today, violet pill OK.
      datePickerTheme: DatePickerThemeData(
        backgroundColor: cc.card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        headerBackgroundColor: Brand.royal,
        headerForegroundColor: Colors.white,
        headerHelpStyle: text.labelMedium?.copyWith(color: Colors.white.withValues(alpha: 0.8)),
        headerHeadlineStyle: text.headlineMedium?.copyWith(color: Colors.white, fontSize: 30),
        dividerColor: Colors.transparent,
        weekdayStyle: text.labelMedium?.copyWith(color: cc.muted),
        dayStyle: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        dayForegroundColor: WidgetStateProperty.resolveWith((s) {
          if (s.contains(WidgetState.selected)) return Colors.white;
          if (s.contains(WidgetState.disabled)) return scheme.onSurface.withValues(alpha: 0.3);
          return scheme.onSurface;
        }),
        dayBackgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Brand.royal : Colors.transparent,
        ),
        dayOverlayColor: WidgetStatePropertyAll(Brand.royal.withValues(alpha: 0.1)),
        todayForegroundColor: WidgetStateProperty.resolveWith((s) {
          if (s.contains(WidgetState.selected)) return Colors.white;
          return dark ? Brand.blue300 : Brand.royal;
        }),
        todayBackgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Brand.royal : Colors.transparent,
        ),
        // No ring on today: it showed as a pink border around the picked day.
        todayBorder: BorderSide.none,
        yearStyle: text.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
        yearForegroundColor: WidgetStateProperty.resolveWith((s) {
          if (s.contains(WidgetState.selected)) return Colors.white;
          if (s.contains(WidgetState.disabled)) return scheme.onSurface.withValues(alpha: 0.3);
          return scheme.onSurface;
        }),
        yearBackgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Brand.royal : Colors.transparent,
        ),
        yearOverlayColor: WidgetStatePropertyAll(Brand.royal.withValues(alpha: 0.1)),
        cancelButtonStyle: _pickerCancel(text, dark),
        confirmButtonStyle: _pickerConfirm(text),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: dark ? scheme.surfaceContainerHigh : Brand.blue50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Brand.royal, width: 1.6),
          ),
        ),
      ),
      // Time picker to match: lavender hour/minute boxes, violet dial hand,
      // violet AM/PM choice and the same Cancel / OK buttons.
      timePickerTheme: TimePickerThemeData(
        backgroundColor: cc.card,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        helpTextStyle: text.labelMedium?.copyWith(color: cc.muted),
        hourMinuteShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        hourMinuteColor: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? (dark ? Brand.royal.withValues(alpha: 0.35) : Brand.blue50)
              : (dark ? scheme.surfaceContainerHigh : const Color(0xFFF5F2FF)),
        ),
        hourMinuteTextColor: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected) ? (dark ? Colors.white : Brand.royal) : scheme.onSurface,
        ),
        hourMinuteTextStyle: text.displayMedium?.copyWith(fontSize: 48),
        dayPeriodShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        dayPeriodBorderSide: BorderSide(color: scheme.outline),
        dayPeriodColor: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Brand.royal : Colors.transparent,
        ),
        dayPeriodTextColor: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Colors.white : scheme.onSurface,
        ),
        dayPeriodTextStyle: text.labelLarge,
        dialBackgroundColor: dark ? scheme.surfaceContainerHigh : const Color(0xFFF5F2FF),
        dialHandColor: Brand.royal,
        dialTextColor: WidgetStateColor.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Colors.white : scheme.onSurface,
        ),
        dialTextStyle: text.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
        entryModeIconColor: dark ? Brand.blue300 : Brand.royal,
        cancelButtonStyle: _pickerCancel(text, dark, inPaddedDialog: true),
        confirmButtonStyle: _pickerConfirm(text, inPaddedDialog: true),
        padding: _timePickerPadding,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: dark ? Brand.darkSurfaceHigh : Brand.ink,
        contentTextStyle: text.bodyMedium?.copyWith(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.control)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cc.card,
        indicatorColor: scheme.primaryContainer,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStatePropertyAll(text.labelSmall),
        height: 68,
      ),
      // Figma toggles: solid primary track, white thumb, no outline.
      // Like SoftSwitch: violet track when on, lavender when off, white knob.
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? Brand.royal
              : (dark ? scheme.surfaceContainerHigh : const Color(0xFFE4DDFB)),
        ),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: BorderSide(color: dark ? Colors.white38 : const Color(0xFFC6B6FF), width: 1.6),
        fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? Brand.royal : null),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Brand.royal : (dark ? Colors.white38 : const Color(0xFFC6B6FF)),
        ),
      ),
    );
  }
}

/// A stadium (capsule) inset from the button's edges by [margin]: the
/// picker pills' outer gap, kept inside the shape so painting and clipping
/// agree.
class _InsetStadium extends OutlinedBorder {
  const _InsetStadium(this.margin, {super.side});

  final EdgeInsetsDirectional margin;

  RRect _pill(Rect rect, TextDirection? textDirection) {
    final r = margin.resolve(textDirection ?? TextDirection.ltr).deflateRect(rect);
    return RRect.fromRectAndRadius(r, Radius.circular(r.shortestSide / 2));
  }

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(side.strokeInset);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      Path()..addRRect(_pill(rect, textDirection).deflate(side.strokeInset));

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => Path()..addRRect(_pill(rect, textDirection));

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none) return;
    canvas.drawRRect(_pill(rect, textDirection).deflate(side.strokeInset / 2), side.toPaint());
  }

  @override
  _InsetStadium copyWith({BorderSide? side}) => _InsetStadium(margin, side: side ?? this.side);

  @override
  ShapeBorder scale(double t) => _InsetStadium(margin * t, side: side.scale(t));

  @override
  bool operator ==(Object other) => other is _InsetStadium && other.margin == margin && other.side == side;

  @override
  int get hashCode => Object.hash(margin, side);
}
