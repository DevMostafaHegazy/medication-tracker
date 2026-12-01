import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_typography.dart';
import '../utils/clock_math.dart';
import 'clock_models.dart';

/// Paints the Today analog clock.
///
/// The clock is redrawn from [repaint] every frame, so [shouldRepaint] only
/// has to compare the static configuration that changes when the hero
/// rebuilds.
class ClockPainter extends CustomPainter {
  ClockPainter({
    required Listenable repaint,
    required this.frame,
    required this.doses,
    required this.nextDoseKey,
    required this.isToday,
    required this.heroColor,
    required this.reduceMotion,
    this.flashDose,
    this.flashStart,
  }) : super(repaint: repaint);

  final ClockFrame frame;
  final List<ClockDose> doses;
  final String? nextDoseKey;
  final bool isToday;
  final Color heroColor;
  final bool reduceMotion;
  final ClockDose? flashDose;
  final Duration? flashStart;

  static const List<int> _numeralHours = <int>[12, 3, 6, 9];

  List<TextPainter>? _cachedNumerals;
  double _cachedNumeralSize = 0;

  @override
  void paint(Canvas canvas, Size size) {
    final double diameter = size.shortestSide;
    if (diameter <= 4) return;

    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = diameter / 2;
    final double entrance = reduceMotion ? 1 : frame.entrance.clamp(0.0, 1.0);
    final DateTime now = frame.now;

    _paintTicks(canvas, center, radius, diameter, entrance);
    _paintNumerals(canvas, center, radius, diameter, entrance);
    _paintDoseArc(canvas, center, radius, now);
    _paintDashes(canvas, center, radius, diameter, now);
    _paintHands(canvas, center, radius, now, entrance);

    canvas.drawCircle(center, 6, Paint()..color = Colors.white);
  }

  void _paintTicks(
    Canvas canvas,
    Offset center,
    double radius,
    double diameter,
    double entrance,
  ) {
    final double reveal = _easeOutCubic((entrance / 0.52).clamp(0.0, 1.0));
    if (reveal <= 0) return;

    final Paint minutePaint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.2;
    final Paint hourPaint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.5;

    for (int minute = 0; minute < 60; minute++) {
      final double progress = minute / 60;
      final double fade = ((reveal - progress) / 0.08).clamp(0.0, 1.0);
      if (fade <= 0) continue;

      final bool hourTick = minute % 5 == 0;
      final double angle = minute * 6 * math.pi / 180;
      final double outer = radius - 1;
      final double inner = outer - diameter * (hourTick ? 0.052 : 0.024);
      final Offset start =
          center + Offset(math.sin(angle) * outer, -math.cos(angle) * outer);
      final Offset end =
          center + Offset(math.sin(angle) * inner, -math.cos(angle) * inner);

      if (hourTick) {
        hourPaint.color = Colors.white.withValues(alpha: 0.70 * fade);
        canvas.drawLine(start, end, hourPaint);
      } else {
        minutePaint.color = Colors.white.withValues(alpha: 0.20 * fade);
        canvas.drawLine(start, end, minutePaint);
      }
    }
  }

  void _paintNumerals(
    Canvas canvas,
    Offset center,
    double radius,
    double diameter,
    double entrance,
  ) {
    final double opacity = _easeOutCubic(
      ((entrance - 0.34) / 0.40).clamp(0.0, 1.0),
    );
    if (opacity <= 0) return;

    final double fontSize = diameter * 0.06;
    final double hourTickInner = radius - 1 - diameter * 0.052;
    final double numeralRadius = math.max(
      radius * 0.72 + fontSize * 0.5 + 1,
      hourTickInner - fontSize * 0.58 - 2,
    );
    if (opacity >= 0.999 &&
        _cachedNumerals != null &&
        _cachedNumeralSize == fontSize) {
      _paintNumeralPainters(canvas, center, numeralRadius, _cachedNumerals!);
      return;
    }

    final List<TextPainter> painters = <TextPainter>[];
    for (final int hour in _numeralHours) {
      painters.add(
        TextPainter(
          text: TextSpan(
            text: '$hour',
            style: TextStyle(
              fontFamily: AppTypography.latinFamily,
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.70 * opacity),
              height: 1,
            ),
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          textScaler: TextScaler.noScaling,
        )..layout(),
      );
    }
    _paintNumeralPainters(canvas, center, numeralRadius, painters);

    if (opacity >= 0.999) {
      _cachedNumerals = painters;
      _cachedNumeralSize = fontSize;
    }
  }

  void _paintNumeralPainters(
    Canvas canvas,
    Offset center,
    double numeralRadius,
    List<TextPainter> painters,
  ) {
    for (int index = 0; index < painters.length; index++) {
      final TextPainter painter = painters[index];
      final int hour = _numeralHours[index];
      final double angle = hour * 30 * math.pi / 180;
      final Offset point =
          center +
          Offset(
            math.sin(angle) * numeralRadius,
            -math.cos(angle) * numeralRadius,
          );
      painter.paint(
        canvas,
        point - Offset(painter.width / 2, painter.height / 2),
      );
    }
  }

  void _paintDoseArc(
    Canvas canvas,
    Offset center,
    double radius,
    DateTime now,
  ) {
    if (nextDoseKey == null) return;
    ClockDose? next;
    for (final ClockDose dose in doses) {
      if (dose.identityKey == nextDoseKey) {
        next = dose;
        break;
      }
    }
    if (next == null) return;
    final double sweep = arcSweepDegrees(now, next.scheduledAt);
    if (sweep <= 0.01) return;
    final double entrance = reduceMotion
        ? 1
        : _dashEntranceScale(frame.entrance);
    if (entrance <= 0) return;
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = next.color.withValues(alpha: 0.35 * entrance);
    final Rect rim = Rect.fromCircle(center: center, radius: radius - 2);
    final double start = (arcStartAngle(now) - 90) * math.pi / 180;
    canvas.drawArc(rim, start, sweep * math.pi / 180, false, paint);
  }

  void _paintHands(
    Canvas canvas,
    Offset center,
    double radius,
    DateTime now,
    double entrance,
  ) {
    final double sweep = _easeOutCubic(
      ((entrance - 0.18) / 0.58).clamp(0.0, 1.0),
    );
    if (sweep <= 0) return;

    final double hour = hourHandAngle(now) * sweep * math.pi / 180;
    final double minute = minuteHandAngle(now) * sweep * math.pi / 180;
    final double second = secondHandAngle(now) * sweep * math.pi / 180;

    _drawHand(
      canvas,
      center,
      angle: hour,
      length: radius * 0.42,
      width: 6,
      tail: 0,
      color: Colors.white,
    );
    _drawHand(
      canvas,
      center,
      angle: minute,
      length: radius * 0.62,
      width: 4,
      tail: 0,
      color: Colors.white,
    );
    _drawHand(
      canvas,
      center,
      angle: second,
      length: radius * 0.72,
      width: 1.5,
      tail: radius * 0.10,
      color: Colors.white.withValues(alpha: 0.60),
    );
  }

  void _drawHand(
    Canvas canvas,
    Offset center, {
    required double angle,
    required double length,
    required double width,
    required double tail,
    required Color color,
  }) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    canvas.drawLine(Offset(0, tail), Offset(0, -length), paint);
    canvas.restore();
  }

  void _paintDashes(
    Canvas canvas,
    Offset center,
    double radius,
    double diameter,
    DateTime now,
  ) {
    final double dashEntrance = reduceMotion
        ? 1
        : _dashEntranceScale(frame.entrance);
    final bool hasNext = nextDoseKey != null;
    final List<_DashPlacement> visible = <_DashPlacement>[];
    if (hasNext) {
      final List<ClockDose> eligible = <ClockDose>[];
      for (final ClockDose dose in doses) {
        if (_showsOnRim(dose, now)) eligible.add(dose);
      }
      final List<double> offsets = stackedDashOffsets(<DateTime>[
        for (final ClockDose dose in eligible) dose.scheduledAt,
      ]);
      for (int index = 0; index < eligible.length; index++) {
        final ClockDose dose = eligible[index];
        visible.add(
          _DashPlacement(
            dose: dose,
            angle: doseDashAngle(dose.scheduledAt) + offsets[index],
            next: dose.identityKey == nextDoseKey,
            late: isToday && dose.scheduledAt.isBefore(now),
          ),
        );
      }
    }

    final double flash = _flashProgress();
    final bool flashActive = flash >= 0 && flash < 1;
    final Set<String> flashedIds = <String>{};
    if (flashActive && flashDose != null) {
      flashedIds.add(flashDose!.identityKey);
    }

    for (final _DashPlacement placement in visible) {
      if (flashedIds.contains(placement.dose.identityKey)) continue;
      if (dashEntrance <= 0) continue;
      final double period = placement.late ? 1.1 : 2.0;
      final double pulse = reduceMotion
          ? 0
          : 0.5 +
                0.5 *
                    math.sin(
                      (frame.elapsed.inMicroseconds / 1000000 / period) *
                          math.pi *
                          2,
                    );
      final double opacity = reduceMotion
          ? 1
          : placement.next
          ? 0.7 + 0.3 * pulse
          : placement.late
          ? 0.7 + 0.3 * pulse
          : 1;
      final double scale = reduceMotion
          ? 1
          : placement.next
          ? 1 + 0.08 * pulse
          : placement.late
          ? 1 + 0.04 * pulse
          : 1;
      _drawDash(
        canvas,
        center,
        radius: radius,
        diameter: diameter,
        angle: placement.angle,
        color: placement.dose.color,
        lengthFactor: placement.next ? 0.1125 : 0.09,
        thickness: 6,
        opacity: opacity,
        scale: scale * dashEntrance,
        outlined: _needsOutline(placement.dose.color),
      );
    }

    if (!flashActive || flashDose == null) return;
    final ClockDose dose = flashDose!;
    _DashPlacement? existing;
    for (final _DashPlacement placement in visible) {
      if (placement.dose.identityKey == dose.identityKey) {
        existing = placement;
        break;
      }
    }
    final double settle = ((flash - 0.28) / 0.72).clamp(0.0, 1.0);
    final double opacity = 1 - settle;
    final Color flashColor = Color.lerp(
      dose.color,
      Colors.white,
      0.82 * (1 - settle),
    )!;
    _drawDash(
      canvas,
      center,
      radius: radius,
      diameter: diameter,
      angle: existing?.angle ?? doseDashAngle(dose.scheduledAt),
      color: flashColor,
      lengthFactor: (existing?.next ?? false) ? 0.1125 : 0.09,
      thickness: 6 + 1.5 * (1 - settle),
      opacity: opacity,
      scale: 1 + 0.10 * (1 - settle),
      outlined: false,
    );
  }

  bool _showsOnRim(ClockDose dose, DateTime now) {
    if (dose.identityKey == nextDoseKey) return true;
    if (!isToday) return true;
    final Duration difference = dose.scheduledAt.difference(now);
    if (difference.isNegative) return true;
    return difference <= const Duration(hours: 12);
  }

  double _flashProgress() {
    if (flashDose == null || flashStart == null) return -1;
    final int milliseconds = (frame.elapsed - flashStart!).inMilliseconds;
    return milliseconds / 360;
  }

  void _drawDash(
    Canvas canvas,
    Offset center, {
    required double radius,
    required double diameter,
    required double angle,
    required Color color,
    required double lengthFactor,
    required double thickness,
    required double opacity,
    required double scale,
    required bool outlined,
  }) {
    if (opacity <= 0.001 || scale <= 0.01) return;
    final double length = diameter * lengthFactor * scale;
    if (length <= 1) return;
    final double paintThickness = thickness * scale.clamp(0.9, 1.2);
    final double outer = radius - paintThickness / 2;
    final double inner = math.max(0, radius - length + paintThickness / 2);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle * math.pi / 180);
    final Offset start = Offset(0, -outer);
    final Offset end = Offset(0, -inner);
    if (outlined) {
      canvas.drawLine(
        start,
        end,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.90 * opacity)
          ..strokeWidth = paintThickness + 3
          ..strokeCap = StrokeCap.round,
      );
    }
    canvas.drawLine(
      start,
      end,
      Paint()
        ..color = color.withValues(alpha: opacity)
        ..strokeWidth = paintThickness
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
  }

  bool _needsOutline(Color color) {
    final double foreground = color.computeLuminance();
    final double background = heroColor.computeLuminance();
    final double lighter = math.max(foreground, background);
    final double darker = math.min(foreground, background);
    return (lighter + 0.05) / (darker + 0.05) < 3;
  }

  double _dashEntranceScale(double entrance) {
    if (entrance <= 0.70) return 0;
    final double t = ((entrance - 0.70) / 0.30).clamp(0.0, 1.0);
    return _easeOutBack(t);
  }

  double _easeOutCubic(double t) {
    final double inverse = 1 - t;
    return 1 - inverse * inverse * inverse;
  }

  double _easeOutBack(double t) {
    const double c1 = 1.2;
    const double c3 = c1 + 1;
    final double inverse = t - 1;
    return 1 + c3 * inverse * inverse * inverse + c1 * inverse * inverse;
  }

  @override
  bool shouldRepaint(ClockPainter oldDelegate) {
    if (oldDelegate.frame != frame) return true;
    if (oldDelegate.nextDoseKey != nextDoseKey) return true;
    if (oldDelegate.isToday != isToday) return true;
    if (oldDelegate.heroColor != heroColor) return true;
    if (oldDelegate.reduceMotion != reduceMotion) return true;
    if (oldDelegate.flashDose != flashDose) return true;
    if (oldDelegate.flashStart != flashStart) return true;
    return !listEquals(oldDelegate.doses, doses);
  }
}

class _DashPlacement {
  const _DashPlacement({
    required this.dose,
    required this.angle,
    required this.next,
    required this.late,
  });

  final ClockDose dose;
  final double angle;
  final bool next;
  final bool late;
}
