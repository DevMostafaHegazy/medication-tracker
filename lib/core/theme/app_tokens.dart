import 'package:flutter/widgets.dart';

/// Spacing follows a strict 4-point grid with an 8-point rhythm.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double huge = 56;
  static const double screen = 20;
  static const double minTouch = 44;
}

/// All corner radii in one place, using generous continuous shapes.
abstract final class AppRadii {
  static const double xs = 10;
  static const double sm = 14;
  static const double md = 20;
  static const double card = 28;
  static const double large = 32;
  static const double sheet = 36;
  static const double pill = 999;

  static const BorderRadius cardRadius = BorderRadius.all(
    Radius.circular(card),
  );
  static const BorderRadius smallRadius = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius sheetRadius = BorderRadius.vertical(
    top: Radius.circular(sheet),
  );
  static const BorderRadius pillRadius = BorderRadius.all(
    Radius.circular(pill),
  );
  static const ShapeBorder cardShape = RoundedSuperellipseBorder(
    borderRadius: cardRadius,
  );
}

/// Blur, saturation, and translucency values used exclusively by
/// [GlassContainer] and [LightGlass].
abstract final class GlassTokens {
  /// Never animated. One constant sigma keeps every glass surface coherent.
  static const double blurSigma = 24;

  /// Preferred / maximum number of real backdrop filters on screen.
  static const int maxBackdropFilters = 2;

  /// Backdrop saturation boost applied after the blur.
  static const double saturation = 1.9;

  static const double borderWidth = 0.75;
  static const double innerHighlightHeight = 1;
  static const double rowBorderWidth = 0.75;

  /// The lite tier deliberately has no fallback fill: it shares the exact
  /// same tint, edge, and top wash as the full tier. Only the blur is absent.
  /// Actual fill colours live in AppPalette (sheetGlassDark/Light).
  static const double liteTopWashHeight = 0.34;

  static const double pressScale = 0.96;

  /// Translucent black used for the primary action over the red hero.
  static const Color heroButtonFill = Color(0x61000000);

  /// Sheet detents as fractions of the screen height.
  static const double sheetCollapsedFraction = 0.60;
  static const double sheetExpandedFraction = 0.20;
  static const double sheetRadius = AppRadii.sheet;
  static const double dragHandleWidth = 38;
  static const double dragHandleHeight = 5;
  static const double sheetShadowBlur = 24;
  static const double sheetShadowOffsetY = 8;
  static const double sheetShadowAlpha = 0.25;
}
