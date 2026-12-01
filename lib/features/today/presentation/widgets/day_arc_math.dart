import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../../domain/entities/dose.dart';

/// Visual state of one dose mark on the day arc.
enum DayArcMarkState { taken, upcoming, late, skipped }

/// A dose reduced to what the arc needs. Keeps the widget independent from
/// repositories while still reflecting real schedule entries.
@immutable
class DayArcDose {
  const DayArcDose({
    required this.identityKey,
    required this.medicationName,
    required this.scheduledAt,
    required this.state,
  });

  final String identityKey;
  final String medicationName;
  final DateTime scheduledAt;
  final DayArcMarkState state;

  DateTime get time => scheduledAt;
}

DayArcMarkState dayArcMarkStateFor(DoseEntry entry) {
  return switch (entry.state) {
    DoseState.taken => DayArcMarkState.taken,
    DoseState.skipped => DayArcMarkState.skipped,
    DoseState.upcoming => DayArcMarkState.upcoming,
    DoseState.late || DoseState.missed => DayArcMarkState.late,
  };
}

/// One positioned dose bar input.
@immutable
class DayArcMark {
  const DayArcMark({
    required this.dose,
    required this.fraction,
    required this.radialOffset,
  });

  final DayArcDose dose;
  final double fraction;
  final double radialOffset;

  @override
  bool operator ==(Object other) {
    return other is DayArcMark &&
        other.dose.identityKey == dose.identityKey &&
        other.dose.state == dose.state &&
        other.fraction == fraction &&
        other.radialOffset == radialOffset;
  }

  @override
  int get hashCode =>
      Object.hash(dose.identityKey, dose.state, fraction, radialOffset);
}

/// Pure time-to-arc math. The dome runs 04:00 to 24:00 as a half ellipse.
abstract final class DayArcMath {
  static const int startMinutes = 4 * 60;
  static const int endMinutes = 24 * 60;
  static const int spanMinutes = endMinutes - startMinutes;

  /// Clamps to the visible day window. 02:00 sits at the dawn end and
  /// anything at or after 24:00 sits at the night end.
  static double fractionForMinutes(int minutes) {
    return ((minutes - startMinutes) / spanMinutes).clamp(0.0, 1.0);
  }

  static double fractionForTime(DateTime time) {
    return fractionForMinutes(time.hour * 60 + time.minute);
  }

  static bool isToday(DateTime selectedDay, DateTime now) {
    return selectedDay.year == now.year &&
        selectedDay.month == now.month &&
        selectedDay.day == now.day;
  }

  /// Past portion of the arc. Whole past days are fully past; future days are
  /// fully future; today follows the local clock.
  static double pastFraction({
    required DateTime selectedDay,
    required DateTime now,
  }) {
    final DateTime selected = DateTime(
      selectedDay.year,
      selectedDay.month,
      selectedDay.day,
    );
    final DateTime today = DateTime(now.year, now.month, now.day);
    final int comparison = selected.compareTo(today);
    if (comparison < 0) return 1;
    if (comparison > 0) return 0;
    return fractionForTime(now);
  }

  /// 0 is the dawn end of the arc. RTL mirrors it so dawn is on the right.
  static double directedFraction(double fraction, {required bool rtl}) {
    final double clamped = fraction.clamp(0.0, 1.0);
    return rtl ? 1 - clamped : clamped;
  }

  static Offset pointOnArc({
    required double fraction,
    required Size size,
    required bool rtl,
    double sideInset = 12,
    double topInset = 10,
    double bottomInset = 6,
  }) {
    final double directed = directedFraction(fraction, rtl: rtl);
    final double angle = math.pi + directed * math.pi;
    final double radiusX = math.max(1, size.width / 2 - sideInset);
    final double radiusY = math.max(1, size.height - topInset - bottomInset);
    final Offset center = Offset(size.width / 2, size.height - bottomInset);
    return Offset(
      center.dx + radiusX * math.cos(angle),
      center.dy + radiusY * math.sin(angle),
    );
  }

  /// Unit normal of the ellipse, pointing away from the dome interior.
  static Offset normalOnArc({
    required double fraction,
    required Size size,
    required bool rtl,
    double sideInset = 12,
    double topInset = 10,
    double bottomInset = 6,
  }) {
    final double directed = directedFraction(fraction, rtl: rtl);
    final double angle = math.pi + directed * math.pi;
    final double radiusX = math.max(1, size.width / 2 - sideInset);
    final double radiusY = math.max(1, size.height - topInset - bottomInset);
    final double nx = radiusY * math.cos(angle);
    final double ny = radiusX * math.sin(angle);
    final double length = math.sqrt(nx * nx + ny * ny);
    if (length <= 0.0001) return const Offset(0, -1);
    return Offset(nx / length, ny / length);
  }

  /// Rotation for a dose bar whose long axis follows the arc normal.
  static double markAngle({
    required double fraction,
    required Size size,
    required bool rtl,
  }) {
    final Offset normal = normalOnArc(fraction: fraction, size: size, rtl: rtl);
    return math.atan2(-normal.dx, normal.dy);
  }

  /// Sorts doses by time and gives overlapping marks their radial offsets.
  static List<DayArcMark> marksFor(List<DayArcDose> doses) {
    final List<DayArcDose> sorted = List<DayArcDose>.of(doses)
      ..sort((DayArcDose a, DayArcDose b) {
        final int byTime = a.scheduledAt.compareTo(b.scheduledAt);
        return byTime != 0 ? byTime : a.identityKey.compareTo(b.identityKey);
      });
    final List<double> fractions = <double>[
      for (final DayArcDose dose in sorted) fractionForTime(dose.scheduledAt),
    ];
    final List<double> offsets = stackedRadialOffsets(fractions);
    return <DayArcMark>[
      for (int index = 0; index < sorted.length; index++)
        DayArcMark(
          dose: sorted[index],
          fraction: fractions[index],
          radialOffset: offsets[index],
        ),
    ];
  }

  /// Doses at nearly the same minute are stacked along the radius so their
  /// bars stay readable. Positive offsets point outside the dome.
  static List<double> stackedRadialOffsets(
    List<double> fractions, {
    double threshold = 0.012,
    double step = 6,
  }) {
    final List<double> offsets = List<double>.filled(fractions.length, 0);
    final List<int> order = List<int>.generate(fractions.length, (int i) => i)
      ..sort((int a, int b) {
        final int byValue = fractions[a].compareTo(fractions[b]);
        return byValue != 0 ? byValue : a.compareTo(b);
      });
    int start = 0;
    while (start < order.length) {
      int end = start;
      while (end + 1 < order.length &&
          (fractions[order[end + 1]] - fractions[order[start]]).abs() <=
              threshold) {
        end++;
      }
      final int count = end - start + 1;
      for (int index = 0; index < count; index++) {
        final int slot = order[start + index];
        offsets[slot] = (index - (count - 1) / 2) * step;
      }
      start = end + 1;
    }
    return offsets;
  }
}
