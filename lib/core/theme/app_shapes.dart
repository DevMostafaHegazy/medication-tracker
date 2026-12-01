import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';

/// The single source of continuous (squircle) shapes for the app.
///
/// Every rounded surface with a card-scale radius should use one of these
/// helpers instead of constructing its own border radius. Capsules remain
/// capsules because the superellipse clamps to half the shortest side.
abstract final class AppShapes {
  static const BorderRadius cardRadius = BorderRadius.all(
    Radius.circular(AppRadii.card),
  );
  static const BorderRadius largeRadius = BorderRadius.all(
    Radius.circular(AppRadii.large),
  );
  static const BorderRadius sheetRadius = BorderRadius.vertical(
    top: Radius.circular(AppRadii.sheet),
  );
  static const BorderRadius smallRadius = BorderRadius.all(
    Radius.circular(AppRadii.sm),
  );
  static const BorderRadius mediumRadius = BorderRadius.all(
    Radius.circular(AppRadii.md),
  );

  static ShapeBorder continuous(
    double radius, {
    BorderSide side = BorderSide.none,
  }) {
    return RoundedSuperellipseBorder(
      borderRadius: BorderRadius.all(Radius.circular(radius)),
      side: side,
    );
  }

  static ShapeBorder continuousBorderRadius(
    BorderRadiusGeometry radius, {
    BorderSide side = BorderSide.none,
  }) {
    return RoundedSuperellipseBorder(borderRadius: radius, side: side);
  }

  static ShapeBorder get card => continuous(AppRadii.card);
  static ShapeBorder get large => continuous(AppRadii.large);
  static ShapeBorder get small => continuous(AppRadii.sm);
  static ShapeBorder get medium => continuous(AppRadii.md);
  static ShapeBorder get sheetTop => continuousBorderRadius(sheetRadius);
  static ShapeBorder get pill => continuous(AppRadii.pill);

  /// Convenience for the common solid card surface.
  static ShapeDecoration surface({
    required Color color,
    double radius = AppRadii.card,
    BorderSide side = BorderSide.none,
    List<BoxShadow>? shadows,
  }) {
    return ShapeDecoration(
      color: color,
      shape: continuous(radius, side: side),
      shadows: shadows,
    );
  }
}

/// A superellipse [InputBorder] so text fields share the app's corner shape.
class AppInputBorder extends InputBorder {
  const AppInputBorder({
    super.borderSide = BorderSide.none,
    this.borderRadius = const BorderRadius.all(Radius.circular(AppRadii.card)),
  });

  final BorderRadius borderRadius;

  @override
  bool get isOutline => true;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(borderSide.strokeInset);

  @override
  AppInputBorder copyWith({BorderSide? borderSide}) {
    return AppInputBorder(
      borderSide: borderSide ?? this.borderSide,
      borderRadius: borderRadius,
    );
  }

  @override
  AppInputBorder scale(double t) {
    return AppInputBorder(
      borderSide: borderSide.scale(t),
      borderRadius: borderRadius * t,
    );
  }

  RoundedSuperellipseBorder get _shape =>
      RoundedSuperellipseBorder(borderRadius: borderRadius, side: borderSide);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return _shape.getInnerPath(rect, textDirection: textDirection);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return _shape.getOuterPath(rect, textDirection: textDirection);
  }

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0.0,
    double gapPercentage = 0.0,
    TextDirection? textDirection,
  }) {
    _shape.paint(canvas, rect, textDirection: textDirection);
  }
}
