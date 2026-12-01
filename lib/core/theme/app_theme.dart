import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_shapes.dart';
import 'app_tokens.dart';
import 'app_typography.dart';

/// Builds the light and dark Material themes from semantic design tokens.
abstract final class AppTheme {
  static ThemeData light(Locale locale) {
    return _build(
      brightness: Brightness.light,
      locale: locale,
      colors: AppColors.light,
    );
  }

  static ThemeData dark(Locale locale) {
    return _build(
      brightness: Brightness.dark,
      locale: locale,
      colors: AppColors.dark,
    );
  }

  static ThemeData _build({
    required Brightness brightness,
    required Locale locale,
    required AppColors colors,
  }) {
    final bool isArabic = locale.languageCode == 'ar';
    final ColorScheme scheme = brightness == Brightness.light
        ? ColorScheme.light(
            primary: colors.primary,
            onPrimary: colors.onPrimary,
            secondary: colors.sectionMidday,
            onSecondary: AppPalette.ink,
            surface: colors.background,
            onSurface: colors.textPrimary,
            surfaceContainerHighest: colors.elevated,
            outline: colors.outline,
            error: const Color(0xFFB3261E),
            onError: Colors.white,
          )
        : ColorScheme.dark(
            primary: colors.primary,
            onPrimary: colors.onPrimary,
            secondary: colors.sectionMidday,
            onSecondary: AppPalette.ink,
            surface: colors.background,
            onSurface: colors.textPrimary,
            surfaceContainerHighest: colors.elevated,
            outline: colors.outline,
            error: const Color(0xFFFFB4AB),
            onError: const Color(0xFF690005),
          );
    final TextTheme textTheme = AppTypography.textTheme(
      primary: colors.textPrimary,
      secondary: colors.textSecondary,
      isArabic: isArabic,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.background,
      fontFamily: AppTypography.familyFor(locale),
      textTheme: textTheme,
      dividerColor: colors.outline,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
        },
      ),
      iconTheme: IconThemeData(color: colors.textPrimary, size: 22),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleMedium,
        iconTheme: IconThemeData(color: colors.textPrimary, size: 22),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: AppInputBorder(),
        enabledBorder: AppInputBorder(
          borderSide: BorderSide(color: colors.outline, width: 1),
        ),
        focusedBorder: AppInputBorder(
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
        errorBorder: AppInputBorder(
          borderSide: BorderSide(color: scheme.error, width: 1),
        ),
        hintStyle: textTheme.bodyMedium,
        labelStyle: textTheme.labelMedium,
        errorStyle: textTheme.bodySmall?.copyWith(color: scheme.error),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.glassButtonTint,
          foregroundColor: colors.onPrimary,
          minimumSize: const Size.fromHeight(54),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge?.copyWith(
            color: colors.onPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: AppShapes.large,
        titleTextStyle: textTheme.headlineSmall,
        contentTextStyle: textTheme.bodyMedium,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        modalElevation: 0,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: Color.alphaBlend(
          colors.elevated,
          brightness == Brightness.dark
              ? const Color(0xF20B0B0D)
              : Colors.white,
        ),
        surfaceTintColor: Colors.transparent,
        shape: AppShapes.small,
        textStyle: textTheme.bodyMedium?.copyWith(color: colors.textPrimary),
      ),
      extensions: <ThemeExtension<dynamic>>[colors],
    );
  }
}
