import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_shapes.dart';
import '../theme/app_tokens.dart';

class LightGlass extends StatelessWidget {
  const LightGlass({
    super.key,
    required this.child,
    this.borderRadius = AppShapes.cardRadius,
    this.padding,
    this.margin,
    this.tint,
    this.tintStrength = 0.14,
    this.shadows,
    this.width,
    this.height,
    this.constraints,
    this.selected = false,
    this.fill,
    this.borderStart,
    this.borderEnd,
  });

  final Widget child;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  /// Per-medication accent goes here: a thin tinted layer, never a solid card.
  final Color? tint;
  final double tintStrength;
  final List<BoxShadow>? shadows;
  final double? width;
  final double? height;
  final BoxConstraints? constraints;
  final bool selected;
  final Color? fill;
  final Color? borderStart;
  final Color? borderEnd;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final Brightness brightness = Theme.of(context).brightness;
    final Color base =
        fill ?? (selected ? colors.glassFillStrong : colors.glassFill);
    final Color resolved = tint == null
        ? base
        : Color.alphaBlend(
            tint!.withValues(
              alpha: brightness == Brightness.dark
                  ? tintStrength
                  : tintStrength + 0.06,
            ),
            base,
          );
    return Container(
      width: width,
      height: height,
      constraints: constraints,
      margin: margin,
      decoration: ShapeDecoration(
        color: resolved,
        shape: AppShapes.continuousBorderRadius(borderRadius),
        shadows: shadows,
      ),
      child: CustomPaint(
        painter: _LightGlassWashPainter(
          borderRadius: borderRadius,
          wash: AppPalette.white.withValues(alpha: selected ? 0.07 : 0.045),
        ),
        foregroundPainter: GlassEdgePainter(
          borderRadius: borderRadius,
          start:
              borderStart ??
              (selected ? colors.glassEdgeBright : colors.glassBorderStart),
          end: borderEnd ?? colors.glassBorderEnd,
          innerHighlight: colors.glassInnerHighlight,
        ),
        child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
      ),
    );
  }
}

/// A soft top-only wash so flat cards catch the same light as the sheet.
class _LightGlassWashPainter extends CustomPainter {
  const _LightGlassWashPainter({
    required this.borderRadius,
    required this.wash,
  });

  final BorderRadius borderRadius;
  final Color wash;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final Path path = AppShapes.continuousBorderRadius(borderRadius)
        .getOuterPath(rect);
    final Paint paint = Paint()
      ..shader = ui.Gradient.linear(
        rect.topCenter,
        Offset(rect.center.dx, size.height * 0.42),
        <Color>[wash, wash.withValues(alpha: 0)],
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_LightGlassWashPainter oldDelegate) {
    return oldDelegate.wash != wash || oldDelegate.borderRadius != borderRadius;
  }
}

/// The shared specular edge: a gradient stroke that is bright at the
/// top-left and fades to the bottom-right, plus a one-pixel inner highlight.
class GlassEdgePainter extends CustomPainter {
  const GlassEdgePainter({
    required this.borderRadius,
    required this.start,
    required this.end,
    required this.innerHighlight,
  });

  final BorderRadius borderRadius;
  final Color start;
  final Color end;
  final Color innerHighlight;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final Path path = AppShapes.continuousBorderRadius(borderRadius)
        .getOuterPath(rect);
    final Paint stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = GlassTokens.borderWidth
      ..shader = ui.Gradient.linear(rect.topLeft, rect.bottomRight, <Color>[
        start,
        end,
      ]);
    canvas.drawPath(path, stroke);

    if (innerHighlight.a < 0.02 || size.width < 12) return;
    // Follow the same rounded path. A straight line would cut across the
    // rounded corners and read as a square white border.
    final Paint highlight = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = GlassTokens.innerHighlightHeight
      ..shader = ui.Gradient.linear(
        rect.topCenter,
        rect.bottomCenter,
        <Color>[innerHighlight, innerHighlight.withValues(alpha: 0)],
        <double>[0, 0.42],
      );
    canvas.drawPath(path, highlight);
  }

  @override
  bool shouldRepaint(GlassEdgePainter oldDelegate) {
    return oldDelegate.start != start ||
        oldDelegate.end != end ||
        oldDelegate.innerHighlight != innerHighlight ||
        oldDelegate.borderRadius != borderRadius;
  }
}

/// Backwards-compatible painter name for callers that imported it indirectly.
typedef SpecularBorderPainter = GlassEdgePainter;
