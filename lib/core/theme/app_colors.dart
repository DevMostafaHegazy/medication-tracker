import 'package:material_ui/material_ui.dart';

/// The black + red product palette, independent of brightness.
abstract final class AppPalette {
  static const Color ink = Color(0xFF1E1F24);
  static const Color cream = Color(0xFFF5F3EA);
  static const Color black = Color(0xFF0B0B0D);

  /// The single hero red. Everything red in the product derives from these.
  static const Color heroRed = Color(0xFFB5121B);
  static const Color heroRedPressed = Color(0xFF8F0D14);
  static const Color heroRedSoft = Color(0xFFC9333B);
  static const Color heroRedButtonLight = Color(0xE6B5121B);
  static const Color heroRedButtonDark = Color(0xC7B5121B);
  static const Color white = Color(0xFFFFFFFF);

  /// Smoked sheet glass: the exact same fill is used by the lite and full
  /// tiers, so switching tiers never changes the sheet's colour.
  static const Color sheetGlassDark = Color(0x82000000); // black @ 51%
  static const Color sheetGlassLight = Color(0xB0F3EEE4); // warm, not white
  static const Color sheetTopWash = Color(0x0DFFFFFF);

  // Medication accents. They are only used as thin tints and pill graphics.
  static const Color coral = Color(0xFFFF6B5E);
  static const Color amber = Color(0xFFFFC53D);
  static const Color mint = Color(0xFF3DD6C6);
  static const Color lavender = Color(0xFFB79CFF);
  static const Color sky = Color(0xFF6FA8FF);
  static const Color pink = Color(0xFFFF7AA8);
  static const Color lime = Color(0xFFC6F135);
  static const Color sand = Color(0xFFE7C9A9);
  static const Color ocean = Color(0xFF3A86FF);
  static const Color indigo = Color(0xFF3F4FD8);
  static const Color grape = Color(0xFF8A45D4);
  static const Color rose = Color(0xFFFF6B9A);
  static const Color peach = Color(0xFFFFB27D);
  static const Color gold = Color(0xFFF4C95D);
  static const Color ice = Color(0xFFA8DADC);
  static const Color forest = Color(0xFF2F7D5C);

  /// Smoked strip glass over the red hero. A fixed session token, never
  /// swapped for a lighter surface on slower frames.
  static const Color blisterGlass = Color(0x4D000000); // black @ 30%

  /// Deep, light-catching red for the lower half of a blister capsule.
  static const Color blisterCapsuleRed = Color(0xFFE2575D);
}

/// One medication accent together with a readable ink for accent swatches.
@immutable
class AccentColor {
  const AccentColor({required this.fill, required this.ink});

  final Color fill;
  final Color ink;
}

/// Ordered medication accents stored by index in the database.
abstract final class AccentPalette {
  static const List<AccentColor> values = <AccentColor>[
    AccentColor(fill: AppPalette.coral, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.amber, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.mint, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.lavender, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.sky, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.pink, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.lime, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.sand, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.ocean, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.indigo, ink: AppPalette.white),
    AccentColor(fill: AppPalette.grape, ink: AppPalette.white),
    AccentColor(fill: AppPalette.rose, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.peach, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.gold, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.ice, ink: AppPalette.ink),
    AccentColor(fill: AppPalette.forest, ink: AppPalette.white),
  ];

  static AccentColor at(int index) {
    return values[index % values.length];
  }
}

/// Theme-aware semantic colors. Every translucent value is consumed through
/// GlassContainer or LightGlass; no opaque grey surface is defined here.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surface,
    required this.elevated,
    required this.primary,
    required this.onPrimary,
    required this.textPrimary,
    required this.textSecondary,
    required this.outline,
    required this.taken,
    required this.onTaken,
    required this.late,
    required this.onLate,
    required this.skipped,
    required this.onSkipped,
    required this.upcoming,
    required this.onUpcoming,
    required this.glassTint,
    required this.glassHighlight,
    required this.glassBorderStart,
    required this.glassBorderEnd,
    required this.glassShadow,
    required this.skeleton,
    required this.hero,
    required this.onHero,
    required this.onHeroSecondary,
    required this.sectionMorning,
    required this.sectionMidday,
    required this.sectionEvening,
    required this.sectionNight,
    required this.glassFill,
    required this.glassFillStrong,
    required this.glassRowTint,
    required this.glassButtonTint,
    required this.glassInnerHighlight,
    required this.glassEdgeBright,
    required this.glassEdgeDim,
    required this.glassNavigationFill,
    required this.glassSelectionFill,
  });

  final Color background;
  final Color surface;
  final Color elevated;
  final Color primary;
  final Color onPrimary;
  final Color textPrimary;
  final Color textSecondary;
  final Color outline;
  final Color taken;
  final Color onTaken;
  final Color late;
  final Color onLate;
  final Color skipped;
  final Color onSkipped;
  final Color upcoming;
  final Color onUpcoming;
  final Color glassTint;
  final Color glassHighlight;
  final Color glassBorderStart;
  final Color glassBorderEnd;
  final Color glassShadow;
  final Color skeleton;

  final Color hero;
  final Color onHero;
  final Color onHeroSecondary;
  final Color sectionMorning;
  final Color sectionMidday;
  final Color sectionEvening;
  final Color sectionNight;

  final Color glassFill;
  final Color glassFillStrong;
  final Color glassRowTint;
  final Color glassButtonTint;
  final Color glassInnerHighlight;
  final Color glassEdgeBright;
  final Color glassEdgeDim;

  /// Clear Apple-style glass for the floating navigation bar.
  final Color glassNavigationFill;

  /// Neutral white selection capsule used by segmented controls and tabs.
  final Color glassSelectionFill;

  static const AppColors light = AppColors(
    background: AppPalette.cream,
    surface: Color(0x94FFFFFF),
    elevated: Color(0xB8FFFFFF),
    primary: AppPalette.heroRed,
    onPrimary: AppPalette.white,
    textPrimary: AppPalette.ink,
    textSecondary: Color(0xE61E1F24),
    outline: Color(0x1F1E1F24),
    taken: AppPalette.heroRed,
    onTaken: AppPalette.white,
    late: Color(0xFFB87400),
    onLate: AppPalette.white,
    skipped: Color(0x1A1E1F24),
    onSkipped: Color(0x991E1F24),
    upcoming: Color(0x2E6D4FC4),
    onUpcoming: Color(0xFF4B32A3),
    glassTint: AppPalette.sheetGlassLight,
    glassHighlight: Color(0x7AFFFFFF),
    glassBorderStart: Color(0xCCFFFFFF),
    glassBorderEnd: Color(0x26FFFFFF),
    glassShadow: Color(0x33000000),
    skeleton: Color(0x1A1E1F24),
    hero: AppPalette.heroRed,
    onHero: AppPalette.white,
    onHeroSecondary: AppPalette.white,
    sectionMorning: Color(0xFF8A5200),
    sectionMidday: Color(0xFF0B5F59),
    sectionEvening: Color(0xFF96371E),
    sectionNight: Color(0xFF5536A8),
    glassFill: Color(0x3DFFFFFF),
    glassFillStrong: Color(0x4DFFFFFF),
    glassRowTint: Color(0x33FFFFFF),
    glassButtonTint: AppPalette.heroRedButtonLight,
    glassInnerHighlight: Color(0x66FFFFFF),
    glassEdgeBright: Color(0xCCFFFFFF),
    glassEdgeDim: Color(0x26FFFFFF),
    glassNavigationFill: Color(0x8CFFFFFF),
    glassSelectionFill: Color(0xC7FFFFFF),
  );

  static const AppColors dark = AppColors(
    background: AppPalette.black,
    surface: Color(0x12FFFFFF),
    elevated: Color(0x1FFFFFFF),
    primary: AppPalette.heroRed,
    onPrimary: AppPalette.white,
    textPrimary: AppPalette.white,
    textSecondary: Color(0x99FFFFFF),
    outline: Color(0x26FFFFFF),
    taken: AppPalette.heroRed,
    onTaken: AppPalette.white,
    late: Color(0xFFFFC53D),
    onLate: Color(0xFF2A1D00),
    skipped: Color(0x14FFFFFF),
    onSkipped: Color(0x99FFFFFF),
    upcoming: Color(0x24B79CFF),
    onUpcoming: Color(0xFFE9E0FF),
    glassTint: AppPalette.sheetGlassDark,
    glassHighlight: Color(0x4DFFFFFF),
    glassBorderStart: Color(0x66FFFFFF),
    glassBorderEnd: Color(0x0FFFFFFF),
    glassShadow: Color(0x40000000),
    skeleton: Color(0x1AFFFFFF),
    hero: AppPalette.heroRed,
    onHero: AppPalette.white,
    onHeroSecondary: AppPalette.white,
    sectionMorning: Color(0xFFFFC53D),
    sectionMidday: Color(0xFF3DD6C6),
    sectionEvening: Color(0xFFFF9E7A),
    sectionNight: Color(0xFFB79CFF),
    glassFill: Color(0x18FFFFFF),
    glassFillStrong: Color(0x24FFFFFF),
    glassRowTint: Color(0x12FFFFFF),
    glassButtonTint: AppPalette.heroRedButtonDark,
    glassInnerHighlight: Color(0x4DFFFFFF),
    glassEdgeBright: Color(0x66FFFFFF),
    glassEdgeDim: Color(0x0FFFFFFF),
    glassNavigationFill: Color(0x1AFFFFFF),
    glassSelectionFill: Color(0x2EFFFFFF),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? elevated,
    Color? primary,
    Color? onPrimary,
    Color? textPrimary,
    Color? textSecondary,
    Color? outline,
    Color? taken,
    Color? onTaken,
    Color? late,
    Color? onLate,
    Color? skipped,
    Color? onSkipped,
    Color? upcoming,
    Color? onUpcoming,
    Color? glassTint,
    Color? glassHighlight,
    Color? glassBorderStart,
    Color? glassBorderEnd,
    Color? glassShadow,
    Color? skeleton,
    Color? hero,
    Color? onHero,
    Color? onHeroSecondary,
    Color? sectionMorning,
    Color? sectionMidday,
    Color? sectionEvening,
    Color? sectionNight,
    Color? glassFill,
    Color? glassFillStrong,
    Color? glassRowTint,
    Color? glassButtonTint,
    Color? glassInnerHighlight,
    Color? glassEdgeBright,
    Color? glassEdgeDim,
    Color? glassNavigationFill,
    Color? glassSelectionFill,
  }) {
    return AppColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      elevated: elevated ?? this.elevated,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      outline: outline ?? this.outline,
      taken: taken ?? this.taken,
      onTaken: onTaken ?? this.onTaken,
      late: late ?? this.late,
      onLate: onLate ?? this.onLate,
      skipped: skipped ?? this.skipped,
      onSkipped: onSkipped ?? this.onSkipped,
      upcoming: upcoming ?? this.upcoming,
      onUpcoming: onUpcoming ?? this.onUpcoming,
      glassTint: glassTint ?? this.glassTint,
      glassHighlight: glassHighlight ?? this.glassHighlight,
      glassBorderStart: glassBorderStart ?? this.glassBorderStart,
      glassBorderEnd: glassBorderEnd ?? this.glassBorderEnd,
      glassShadow: glassShadow ?? this.glassShadow,
      skeleton: skeleton ?? this.skeleton,
      hero: hero ?? this.hero,
      onHero: onHero ?? this.onHero,
      onHeroSecondary: onHeroSecondary ?? this.onHeroSecondary,
      sectionMorning: sectionMorning ?? this.sectionMorning,
      sectionMidday: sectionMidday ?? this.sectionMidday,
      sectionEvening: sectionEvening ?? this.sectionEvening,
      sectionNight: sectionNight ?? this.sectionNight,
      glassFill: glassFill ?? this.glassFill,
      glassFillStrong: glassFillStrong ?? this.glassFillStrong,
      glassRowTint: glassRowTint ?? this.glassRowTint,
      glassButtonTint: glassButtonTint ?? this.glassButtonTint,
      glassInnerHighlight: glassInnerHighlight ?? this.glassInnerHighlight,
      glassEdgeBright: glassEdgeBright ?? this.glassEdgeBright,
      glassEdgeDim: glassEdgeDim ?? this.glassEdgeDim,
      glassNavigationFill: glassNavigationFill ?? this.glassNavigationFill,
      glassSelectionFill: glassSelectionFill ?? this.glassSelectionFill,
    );
  }

  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) return this;
    Color blend(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      background: blend(background, other.background),
      surface: blend(surface, other.surface),
      elevated: blend(elevated, other.elevated),
      primary: blend(primary, other.primary),
      onPrimary: blend(onPrimary, other.onPrimary),
      textPrimary: blend(textPrimary, other.textPrimary),
      textSecondary: blend(textSecondary, other.textSecondary),
      outline: blend(outline, other.outline),
      taken: blend(taken, other.taken),
      onTaken: blend(onTaken, other.onTaken),
      late: blend(late, other.late),
      onLate: blend(onLate, other.onLate),
      skipped: blend(skipped, other.skipped),
      onSkipped: blend(onSkipped, other.onSkipped),
      upcoming: blend(upcoming, other.upcoming),
      onUpcoming: blend(onUpcoming, other.onUpcoming),
      glassTint: blend(glassTint, other.glassTint),
      glassHighlight: blend(glassHighlight, other.glassHighlight),
      glassBorderStart: blend(glassBorderStart, other.glassBorderStart),
      glassBorderEnd: blend(glassBorderEnd, other.glassBorderEnd),
      glassShadow: blend(glassShadow, other.glassShadow),
      skeleton: blend(skeleton, other.skeleton),
      hero: blend(hero, other.hero),
      onHero: blend(onHero, other.onHero),
      onHeroSecondary: blend(onHeroSecondary, other.onHeroSecondary),
      sectionMorning: blend(sectionMorning, other.sectionMorning),
      sectionMidday: blend(sectionMidday, other.sectionMidday),
      sectionEvening: blend(sectionEvening, other.sectionEvening),
      sectionNight: blend(sectionNight, other.sectionNight),
      glassFill: blend(glassFill, other.glassFill),
      glassFillStrong: blend(glassFillStrong, other.glassFillStrong),
      glassRowTint: blend(glassRowTint, other.glassRowTint),
      glassButtonTint: blend(glassButtonTint, other.glassButtonTint),
      glassInnerHighlight: blend(
        glassInnerHighlight,
        other.glassInnerHighlight,
      ),
      glassEdgeBright: blend(glassEdgeBright, other.glassEdgeBright),
      glassEdgeDim: blend(glassEdgeDim, other.glassEdgeDim),
      glassNavigationFill: blend(
        glassNavigationFill,
        other.glassNavigationFill,
      ),
      glassSelectionFill: blend(glassSelectionFill, other.glassSelectionFill),
    );
  }
}

/// Short access to the semantic tokens from a widget's context.
extension AppColorsContext on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}
