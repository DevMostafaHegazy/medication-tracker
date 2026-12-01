import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Locale-aware type scale. Arabic suppresses negative tracking.
abstract final class AppTypography {
  static const String latinFamily = 'PlusJakartaSans';
  static const String arabicFamily = 'IBMPlexSansArabic';

  static String familyFor(Locale locale) {
    return locale.languageCode == 'ar' ? arabicFamily : latinFamily;
  }

  static TextTheme textTheme({
    required Color primary,
    required Color secondary,
    required bool isArabic,
  }) {
    final double tracking = isArabic ? 0 : -0.6;
    return TextTheme(
      displayLarge: TextStyle(
        fontSize: 40,
        height: 1.08,
        fontWeight: FontWeight.w700,
        letterSpacing: tracking - 0.4,
        color: primary,
      ),
      displayMedium: TextStyle(
        fontSize: 34,
        height: 1.1,
        fontWeight: FontWeight.w700,
        letterSpacing: tracking - 0.2,
        color: primary,
      ),
      headlineLarge: TextStyle(
        fontSize: 30,
        height: 1.15,
        fontWeight: FontWeight.w700,
        letterSpacing: tracking,
        color: primary,
      ),
      headlineMedium: TextStyle(
        fontSize: 26,
        height: 1.18,
        fontWeight: FontWeight.w700,
        letterSpacing: tracking * 0.8,
        color: primary,
      ),
      headlineSmall: TextStyle(
        fontSize: 22,
        height: 1.22,
        fontWeight: FontWeight.w600,
        letterSpacing: isArabic ? 0 : -0.3,
        color: primary,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        height: 1.25,
        fontWeight: FontWeight.w600,
        letterSpacing: isArabic ? 0 : -0.2,
        color: primary,
      ),
      titleMedium: TextStyle(
        fontSize: 17,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: primary,
      ),
      titleSmall: TextStyle(
        fontSize: 15,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: primary,
      ),
      bodyLarge: TextStyle(
        fontSize: 17,
        height: 1.45,
        fontWeight: FontWeight.w400,
        color: primary,
      ),
      bodyMedium: TextStyle(
        fontSize: 15,
        height: 1.45,
        fontWeight: FontWeight.w400,
        color: secondary,
      ),
      bodySmall: TextStyle(
        fontSize: 13,
        height: 1.4,
        fontWeight: FontWeight.w400,
        color: secondary,
      ),
      labelLarge: TextStyle(
        fontSize: 15,
        height: 1.2,
        fontWeight: FontWeight.w600,
        color: primary,
      ),
      labelMedium: TextStyle(
        fontSize: 13,
        height: 1.2,
        fontWeight: FontWeight.w500,
        color: secondary,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        height: 1.2,
        fontWeight: FontWeight.w500,
        color: secondary,
      ),
    );
  }
}

/// Convenience extension for the most common text styles.
extension AppTypographyContext on BuildContext {
  TextTheme get texts => Theme.of(this).textTheme;
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
