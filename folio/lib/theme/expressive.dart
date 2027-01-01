import 'package:flutter/material.dart';

/// Material 3 Expressive dizájn tokenek (formák, animációs görbék, tipográfia).
class M3Expressive {
  M3Expressive._();

  // Formák és lekerekítések
  static const double radiusExtraLarge = 28.0;
  static const double radiusLarge = 24.0;
  static const double radiusMedium = 16.0;
  static const double radiusSmall = 12.0;
  static const double radiusSegmentedInner = 6.0;
  static const double radiusSegmentedOuter = 24.0;
  static const double radiusPill = 999.0;
  static const double segmentedGap = 3.0;

  // Rugalmas M3 Expressive animációs görbék és időtartamok
  static const Curve spatialCurve = Cubic(0.38, 1.21, 0.22, 1.0);
  static const Curve emphasizedCurve = Curves.easeOutCubic;
  static const Duration fastDuration = Duration(milliseconds: 220);
  static const Duration mediumDuration = Duration(milliseconds: 350);

  /// Szegmentált kártyalista elem sarkai (M3 Expressive csoportosított lista).
  static BorderRadius segmentedRadius(int index, int total) {
    if (total <= 1) {
      return BorderRadius.circular(radiusSegmentedOuter);
    }
    final top = index == 0 ? radiusSegmentedOuter : radiusSegmentedInner;
    final bottom =
        index == total - 1 ? radiusSegmentedOuter : radiusSegmentedInner;
    return BorderRadius.vertical(
      top: Radius.circular(top),
      bottom: Radius.circular(bottom),
    );
  }

  /// Kifejező M3 tipográfiai skála erős hierarchiával.
  static TextTheme buildTextTheme(TextTheme base, Color textColor) {
    return base
        .copyWith(
          displaySmall: base.displaySmall?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
          ),
          headlineLarge: base.headlineLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
          headlineMedium: base.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
          headlineSmall: base.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
          titleLarge: base.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
          titleMedium: base.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.1,
          ),
          titleSmall: base.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          labelLarge: base.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
          labelMedium: base.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.15,
          ),
        )
        .apply(
          bodyColor: textColor,
          displayColor: textColor,
        );
  }
}
