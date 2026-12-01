import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

/// Small hero label over the red field. Pure white is intentional: white on
/// #B5121B reaches WCAG AA (6.8:1), and the tinted-glass buttons are darker.
TextStyle heroLabelStyle(BuildContext context, AppColors colors) {
  return context.texts.labelMedium?.copyWith(
        color: colors.onHeroSecondary,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ) ??
      TextStyle(color: colors.onHeroSecondary);
}

TextStyle heroNumberStyle(
  BuildContext context,
  AppColors colors,
  double size,
  bool isArabic,
) {
  return context.texts.displayLarge?.copyWith(
        color: colors.onHero,
        fontSize: size,
        height: 0.98,
        fontWeight: FontWeight.w500,
        letterSpacing: isArabic ? 0 : -4.2,
      ) ??
      TextStyle(
        color: colors.onHero,
        fontSize: size,
        height: 0.98,
        fontWeight: FontWeight.w500,
        letterSpacing: isArabic ? 0 : -4.2,
      );
}
