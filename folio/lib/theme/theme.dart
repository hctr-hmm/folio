import 'package:folio/models/settings.dart';
import 'package:folio/theme/colors/accent.dart';
import 'package:folio/theme/colors/colors.dart';
import 'package:folio/theme/colors/utils.dart';
import 'package:folio/theme/expressive.dart';
import 'package:folio/theme/observer.dart';
import 'package:flutter/material.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:provider/provider.dart';

class AppTheme {
  static const String _defaultFontFamily = "Montserrat";

  static Color? _paletteAccentLight(CorePalette? palette) =>
      palette != null ? Color(palette.primary.get(40)) : null;
  static Color? _paletteAccentDark(CorePalette? palette) =>
      palette != null ? Color(palette.primary.get(80)) : null;

  // Beépített betűtípusok az M3 szövegstílushoz
  static final Map<String, TextTheme?> googleFontsMap = {
    "Montserrat": Typography.englishLike2021.apply(fontFamily: "Montserrat"),
    "Figtree": Typography.englishLike2021.apply(fontFamily: "Figtree"),
  };

  /// Valódi M3 Expressive tónusos ColorScheme összeállítása.
  static ColorScheme _buildColorScheme({
    required Brightness brightness,
    required Color seedColor,
    required AccentColor accentColor,
    required SettingsProvider settings,
    required Color errorColor,
  }) {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
      dynamicSchemeVariant: DynamicSchemeVariant.expressive,
    );

    if (accentColor == AccentColor.custom) {
      final customBg = settings.customBackgroundColor ?? baseScheme.surface;
      final customHighlight =
          settings.customHighlightColor ?? baseScheme.surfaceContainerLow;
      final isDark = brightness == Brightness.dark;
      final elevated = isDark
          ? ColorsUtils().lighten(customHighlight, amount: 0.05)
          : ColorsUtils().darken(customHighlight, amount: 0.03);
      return baseScheme.copyWith(
        primary: seedColor,
        secondary: seedColor,
        surface: customBg,
        surfaceContainerLowest: customBg,
        surfaceContainerLow: customHighlight,
        surfaceContainer: customHighlight,
        surfaceContainerHigh: elevated,
        surfaceContainerHighest: isDark
            ? ColorsUtils().lighten(customHighlight, amount: 0.09)
            : ColorsUtils().darken(customHighlight, amount: 0.06),
        error: errorColor,
      );
    }

    return baseScheme.copyWith(
      error: errorColor,
    );
  }

  /// Közös M3 Expressive ThemeData építő világos és sötét módhoz.
  static ThemeData _buildTheme(
    BuildContext context, {
    required Brightness brightness,
    CorePalette? palette,
  }) {
    final isDark = brightness == Brightness.dark;
    final appColors = AppColors.fromBrightness(brightness);
    final settings = Provider.of<SettingsProvider>(context, listen: false);
    final accentColor = settings.accentColor;

    final customAccentColor =
        accentColor == AccentColor.custom ? settings.customAccentColor : null;
    Color accent = customAccentColor ??
        accentColorMap[accentColor] ??
        const Color(0xFF247665);

    if (accentColor == AccentColor.adaptive) {
      final userSeed = settings.adaptiveSeedColor;
      if (userSeed != null) {
        accent = userSeed;
      } else if (palette != null) {
        accent = (isDark
                ? _paletteAccentDark(palette)
                : _paletteAccentLight(palette)) ??
            accent;
      }
    }

    final colorScheme = _buildColorScheme(
      brightness: brightness,
      seedColor: accent,
      accentColor: accentColor,
      settings: settings,
      errorColor: appColors.red,
    );

    final backgroundColor = colorScheme.surface;
    final surfaceCard = colorScheme.surfaceContainerLow;
    final textColor = colorScheme.onSurface;
    final fontFamily = settings.fontFamily.isNotEmpty
        ? settings.fontFamily
        : _defaultFontFamily;

    final baseTextTheme = googleFontsMap[fontFamily] ??
        Typography.englishLike2021.apply(fontFamily: _defaultFontFamily);
    final expressiveTextTheme = M3Expressive.buildTextTheme(
      baseTextTheme,
      textColor,
    );

    return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      fontFamily: fontFamily,
      textTheme: !settings.titleOnlyFont ? expressiveTextTheme : null,
      scaffoldBackgroundColor: backgroundColor,
      primaryColor: colorScheme.primary,
      dividerColor: Colors.transparent,
      colorScheme: colorScheme,
      shadowColor: isDark
          ? Colors.black.withValues(alpha: 0.45)
          : appColors.shadow.withValues(alpha: 0.35),
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundColor,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        scrolledUnderElevation: 0,
        elevation: 0,
        iconTheme: IconThemeData(color: colorScheme.onSurface),
        titleTextStyle: TextStyle(
          color: textColor,
          fontSize: 24,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
          fontFamily: fontFamily,
        ),
      ),
      indicatorColor: colorScheme.primary,
      iconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: colorScheme.secondaryContainer,
        indicatorShape: const StadiumBorder(),
        backgroundColor: colorScheme.surfaceContainer,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected
                ? colorScheme.onSecondaryContainer
                : colorScheme.onSurfaceVariant,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12.0,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            color: selected
                ? colorScheme.onSurface
                : colorScheme.onSurfaceVariant,
          );
        }),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        height: 76.0,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: surfaceCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(M3Expressive.radiusLarge),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            fontFamily: fontFamily,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: colorScheme.surfaceContainerHigh,
          foregroundColor: colorScheme.primary,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            fontFamily: fontFamily,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: const StadiumBorder(),
          side: BorderSide(color: colorScheme.outlineVariant, width: 1.2),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            fontFamily: fontFamily,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: const StadiumBorder(),
          textStyle: TextStyle(
            fontWeight: FontWeight.w700,
            fontFamily: fontFamily,
          ),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          shape: const StadiumBorder(),
          selectedBackgroundColor: colorScheme.secondaryContainer,
          selectedForegroundColor: colorScheme.onSecondaryContainer,
          backgroundColor: colorScheme.surfaceContainerHigh,
          foregroundColor: colorScheme.onSurfaceVariant,
          side: BorderSide(color: colorScheme.outlineVariant, width: 0.8),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.onPrimary;
          }
          return colorScheme.outline;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.surfaceContainerHighest;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.transparent;
          }
          return colorScheme.outline;
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHigh,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(M3Expressive.radiusMedium),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(M3Expressive.radiusMedium),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(M3Expressive.radiusMedium),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
        dragHandleSize: const Size(36, 4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(M3Expressive.radiusExtraLarge),
            topRight: Radius.circular(M3Expressive.radiusExtraLarge),
          ),
        ),
        clipBehavior: Clip.antiAlias,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(M3Expressive.radiusExtraLarge),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerHigh,
        selectedColor: colorScheme.secondaryContainer,
        shape: const StadiumBorder(),
        side: BorderSide.none,
        elevation: 0,
        labelStyle: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        extendedPadding: const EdgeInsets.symmetric(horizontal: 24),
      ),
      sliderTheme: SliderThemeData(
        inactiveTrackColor: colorScheme.surfaceContainerHighest,
        activeTrackColor: colorScheme.primary,
        thumbColor: colorScheme.primary,
        trackHeight: 8,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 11),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.primary,
        linearTrackColor: colorScheme.surfaceContainerHighest,
        circularTrackColor: colorScheme.surfaceContainerHighest,
      ),
      expansionTileTheme: ExpansionTileThemeData(
        iconColor: colorScheme.primary,
        collapsedIconColor: colorScheme.onSurfaceVariant,
        shape: const Border(),
        collapsedShape: const Border(),
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(M3Expressive.radiusMedium),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(M3Expressive.radiusMedium),
        ),
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: TextStyle(
          color: colorScheme.onInverseSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardColor: surfaceCard,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Provider.of<ThemeModeObserver>(context, listen: false)
                .updateNavbarColor
            ? backgroundColor
            : null,
      ),
    );
  }

  // Világos M3 Expressive téma
  static ThemeData lightTheme(BuildContext context, {CorePalette? palette}) =>
      _buildTheme(context, brightness: Brightness.light, palette: palette);

  // Sötét M3 Expressive téma
  static ThemeData darkTheme(BuildContext context, {CorePalette? palette}) =>
      _buildTheme(context, brightness: Brightness.dark, palette: palette);
}
