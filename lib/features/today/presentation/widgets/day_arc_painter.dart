import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/motion.dart';
import 'day_arc_math.dart';

/// Cached ellipse geometry. Rebuilt only when the strip changes size.
class DayArcGeometry {
  DayArcGeometry._({
    required this.size,
    required this.arcRect,
    required this.center,
    required this.radiusX,
    required this.radiusY,
    required this.trackPath,
  });

  factory DayArcGeometry.forSize(Size size) {
    const double sideInset = 12;
    const double topInset = 10;
    const double bottomInset = 6;
    final double radiusX = math.max(1, size.width / 2 - sideInset);
    final double radiusY = math.max(1, size.height - topInset - bottomInset);
    final Offset center = Offset(size.width / 2, size.height - bottomInset);
    final Rect rect = Rect.fromCenter(
      center: center,
      width: radiusX * 2,
      height: radiusY * 2,
    );
    return DayArcGeometry._(
      size: size,
      arcRect: rect,
      center: center,
      radiusX: radiusX,
      radiusY: radiusY,
      trackPath: Path()..addArc(rect, math.pi, math.pi),
    );
  }

  final Size size;
  final Rect arcRect;
  final Offset center;
  final double radiusX;
  final double radiusY;
  final Path trackPath;

  Offset pointAt(double fraction, bool rtl) {
    return DayArcMath.pointOnArc(fraction: fraction, size: size, rtl: rtl);
  }

  Offset normalAt(double fraction, bool rtl) {
    return DayArcMath.normalOnArc(fraction: fraction, size: size, rtl: rtl);
  }

  double markAngleAt(double fraction, bool rtl) {
    return DayArcMath.markAngle(fraction: fraction, size: size, rtl: rtl);
  }

  Path pastPath(double fraction, bool rtl) {
    final double progress = fraction.clamp(0.0, 1.0);
    if (progress <= 0.0001) return Path();
    if (rtl) {
      return Path()..addArc(arcRect, math.pi * 2, -math.pi * progress);
    }
    return Path()..addArc(arcRect, math.pi, math.pi * progress);
  }
}

/// Static arc layer. Repaints only when reveal/pop or the dose inputs change;
/// it never animates while the orb sits still.
class DayArcPainter extends CustomPainter {
  DayArcPainter({
    required this.geometry,
    required this.marks,
    required this.pastFraction,
    required this.rtl,
    required this.revealElapsedMs,
    required this.pop,
    required this.popping,
  }) : _track = Paint()
         ..style = PaintingStyle.stroke
         ..strokeWidth = 14
         ..strokeCap = StrokeCap.round
         ..color = AppPalette.white.withValues(alpha: 0.14),
       _past = Paint()
         ..style = PaintingStyle.stroke
         ..strokeWidth = 14
         ..strokeCap = StrokeCap.round
         ..color = AppPalette.white.withValues(alpha: 0.38);

  final DayArcGeometry geometry;
  final List<DayArcMark> marks;
  final double pastFraction;
  final bool rtl;
  final double revealElapsedMs;
  final double pop;
  final Set<String> popping;
  final Paint _track;
  final Paint _past;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final Paint edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 15.2
      ..strokeCap = StrokeCap.round
      ..shader = ui.Gradient.linear(rect.topLeft, rect.bottomRight, <Color>[
        AppPalette.white.withValues(alpha: 0.30),
        AppPalette.white.withValues(alpha: 0.04),
      ]);
    canvas.drawPath(geometry.trackPath, edge);
    canvas.drawPath(geometry.trackPath, _track);
    if (pastFraction > 0.0001) {
      final Path pastPath = geometry.pastPath(pastFraction, rtl);
      canvas.drawPath(pastPath, edge);
      canvas.drawPath(pastPath, _past);
    }
    for (int index = 0; index < marks.length; index++) {
      final DayArcMark mark = marks[index];
      final double local = _revealFor(index);
      if (local <= 0) continue;
      final double popT = popping.contains(mark.dose.identityKey)
          ? 1 + math.sin(math.pi * pop.clamp(0.0, 1.0)) * 0.24
          : 1;
      final double scale = (0.72 + 0.28 * local) * popT;
      _paintMark(canvas, mark, local, scale);
    }
  }

  double _revealFor(int index) {
    final double start =
        index * Motion.dayArcMarkStagger.inMilliseconds.toDouble();
    final double duration = Motion.dayArcMarkReveal.inMilliseconds.toDouble();
    return ((revealElapsedMs - start) / duration).clamp(0.0, 1.0);
  }

  void _paintMark(Canvas canvas, DayArcMark mark, double reveal, double scale) {
    final Offset point =
        geometry.pointAt(mark.fraction, rtl) +
        geometry.normalAt(mark.fraction, rtl) * mark.radialOffset;
    final double angle = geometry.markAngleAt(mark.fraction, rtl);
    final RRect bar = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset.zero,
        width: 4 * scale,
        height: 16 * scale,
      ),
      Radius.circular(2 * scale),
    );
    canvas.save();
    canvas.translate(point.dx, point.dy);
    canvas.rotate(angle);
    switch (mark.dose.state) {
      case DayArcMarkState.taken:
        canvas.drawRRect(bar, Paint()..color = _fade(AppPalette.white, reveal));
      case DayArcMarkState.skipped:
        canvas.drawRRect(
          bar,
          Paint()
            ..color = _fade(AppPalette.white.withValues(alpha: 0.22), reveal),
        );
      case DayArcMarkState.upcoming:
        canvas.drawRRect(
          bar.deflate(0.7),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = _fade(AppPalette.white.withValues(alpha: 0.55), reveal),
        );
      case DayArcMarkState.late:
        canvas.drawRRect(bar, Paint()..color = _fade(AppPalette.black, reveal));
        canvas.drawRRect(
          bar.deflate(0.4),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.9
            ..color = _fade(AppPalette.white.withValues(alpha: 0.82), reveal),
        );
    }
    canvas.restore();
  }

  Color _fade(Color color, double amount) {
    return color.withValues(alpha: color.a * amount);
  }

  @override
  bool shouldRepaint(DayArcPainter oldDelegate) {
    return oldDelegate.geometry != geometry ||
        !listEquals(oldDelegate.marks, marks) ||
        oldDelegate.pastFraction != pastFraction ||
        oldDelegate.rtl != rtl ||
        oldDelegate.revealElapsedMs != revealElapsedMs ||
        oldDelegate.pop != pop ||
        !setEquals(oldDelegate.popping, popping);
  }
}
