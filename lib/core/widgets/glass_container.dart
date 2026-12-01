import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_shadows.dart';
import '../theme/app_shapes.dart';
import '../theme/app_tokens.dart';
import 'glass_config.dart';
import 'light_glass.dart';

export 'glass_config.dart';
export 'light_glass.dart';

/// The single Liquid Glass surface used across the app.
///
/// Lite and Full share one fill token, one edge stroke, and one top wash. Full
/// adds a real BackdropFilter; Lite is a translucent dark tint (no filter).
/// Nothing here reacts to frame timings, so the surface colour is constant for
/// the entire session.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius = AppShapes.cardRadius,
    this.padding,
    this.margin,
    this.blurSigma = GlassTokens.blurSigma,
    this.useBlur = true,
    this.tint,
    this.shadows,
    this.width,
    this.height,
    this.opacity = 1,
    this.fill,
  });

  final Widget child;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  /// Kept for source compatibility. Sigma is never animated.
  final double blurSigma;
  final bool useBlur;

  /// Optional tint mixed into the glass fill.
  final Color? tint;
  final List<BoxShadow>? shadows;
  final double? width;
  final double? height;

  /// Only the tint and border fade. Blur sigma is never animated.
  final double opacity;

  /// Overrides the translucent fill while keeping the glass edge.
  final Color? fill;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final Brightness brightness = Theme.of(context).brightness;
    return ValueListenableBuilder<bool>(
      valueListenable: GlassConfig.changes,
      builder: (BuildContext context, bool lite, Widget? builderChild) {
        final bool blur = useBlur && GlassConfig.blurEnabled;
        final double alpha = opacity.clamp(0.0, 1.0);
        final Color base = _resolveFill(colors, brightness);
        final Color resolved = fill ?? base;
        final Color tinted = Color.lerp(
          const Color(0x00000000),
          resolved,
          alpha,
        )!;
        final List<BoxShadow> shadowList = alpha < 0.05
            ? const <BoxShadow>[]
            : _shadows(context, alpha, lite);
        final Widget content = CustomPaint(
          foregroundPainter: GlassEdgePainter(
            borderRadius: borderRadius,
            start: colors.glassEdgeBright.withValues(
              alpha: colors.glassEdgeBright.a * alpha,
            ),
            end: colors.glassEdgeDim.withValues(
              alpha: colors.glassEdgeDim.a * alpha,
            ),
            innerHighlight: colors.glassInnerHighlight.withValues(
              alpha: colors.glassInnerHighlight.a * alpha,
            ),
          ),
          child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
        );
        final Widget surface = DecoratedBox(
          key: const ValueKey<String>('glass-surface-fill'),
          decoration: ShapeDecoration(
            color: tinted,
            shape: AppShapes.continuousBorderRadius(borderRadius),
          ),
          child: CustomPaint(
            painter: _GlassTopWashPainter(
              borderRadius: borderRadius,
              wash: AppPalette.white.withValues(alpha: 0.05 * alpha),
            ),
            child: content,
          ),
        );
        final Widget clipped = blur
            ? ClipPath(
                clipper: ShapeBorderClipper(
                  shape: AppShapes.continuousBorderRadius(borderRadius),
                ),
                clipBehavior: Clip.antiAlias,
                child: BackdropFilter(
                  filter: GlassFilters.saturatedBlur,
                  child: surface,
                ),
              )
            : surface;

        return Container(
          width: width,
          height: height,
          margin: margin,
          decoration: ShapeDecoration(
            shape: AppShapes.continuousBorderRadius(borderRadius),
            shadows: shadowList,
          ),
          child: RepaintBoundary(child: clipped),
        );
      },
    );
  }

  Color _resolveFill(AppColors colors, Brightness brightness) {
    if (tint != null) {
      final double strength = brightness == Brightness.dark ? 0.34 : 0.24;
      return Color.alphaBlend(
        tint!.withValues(alpha: strength),
        colors.glassTint,
      );
    }
    if (fill != null) return fill!;
    // Lite and Full use the same token. There is deliberately no white/grey
    // performance fallback surface.
    return colors.glassTint;
  }

  List<BoxShadow> _shadows(BuildContext context, double alpha, bool lite) {
    final List<BoxShadow> source =
        shadows ?? AppShadows.forBrightness(Theme.of(context).brightness);
    return source
        .map(
          (BoxShadow shadow) => BoxShadow(
            color: shadow.color.withValues(alpha: shadow.color.a * alpha),
            // A cheap small shadow in lite avoids a large blur on every frame.
            blurRadius: lite
                ? math.min(shadow.blurRadius, 8)
                : shadow.blurRadius,
            offset: lite
                ? Offset(shadow.offset.dx, math.min(shadow.offset.dy, 4))
                : shadow.offset,
            spreadRadius: lite ? 0 : shadow.spreadRadius,
          ),
        )
        .toList(growable: false);
  }
}

/// Slightly lighter at the top edge only. It is painted inside the rounded
/// shape, so children never need a clipping layer.
class _GlassTopWashPainter extends CustomPainter {
  const _GlassTopWashPainter({required this.borderRadius, required this.wash});

  final BorderRadius borderRadius;
  final Color wash;

  @override
  void paint(Canvas canvas, Size size) {
    if (wash.a < 0.01) return;
    final Rect rect = Offset.zero & size;
    final Path path = AppShapes.continuousBorderRadius(borderRadius)
        .getOuterPath(rect);
    final double height = size.height * GlassTokens.liteTopWashHeight;
    final Paint paint = Paint()
      ..shader = ui.Gradient.linear(
        rect.topCenter,
        Offset(rect.center.dx, height),
        <Color>[wash, wash.withValues(alpha: 0)],
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_GlassTopWashPainter oldDelegate) {
    return oldDelegate.wash != wash || oldDelegate.borderRadius != borderRadius;
  }
}
