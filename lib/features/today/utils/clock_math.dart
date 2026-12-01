/// Pure angle math for the Today analog clock.
///
/// This file deliberately has no Flutter imports. Every angle is measured in
/// degrees, clockwise from 12 o'clock.
library;

/// Hour hand angle. 02:36 is exactly 78 degrees.
double hourHandAngle(DateTime time) {
  return ((time.hour % 12) + time.minute / 60) * 30;
}

/// Minute hand angle. 02:36:00 is exactly 216 degrees.
double minuteHandAngle(DateTime time) {
  return (time.minute + time.second / 60) * 6;
}

/// Second hand angle. Milliseconds are included so the hand sweeps smoothly.
double secondHandAngle(DateTime time) {
  return (time.second + time.millisecond / 1000) * 6;
}

/// Angle of a scheduled dose on the 12-hour dial.
///
/// 08:00 is exactly 240 degrees, 20:30 is exactly 255 degrees, and 12:00 is
/// exactly 0 degrees.
double doseDashAngle(DateTime time) {
  return (time.hour % 12) * 30 + time.minute * 0.5;
}

/// Start of the rim progress arc, aligned to the hour hand's five-minute tick.
///
/// This keeps the thin rim arc visually stable as the hand creeps forward;
/// the painter still redraws every minute.
double arcStartAngle(DateTime now) {
  return hourHandAngle(now) - (now.minute % 5) * 0.5;
}

/// Clockwise rim-arc sweep from the current hour hand to the next dose.
///
/// 02:47 to 08:00 is exactly 157.5 degrees.
double arcSweepDegrees(DateTime now, DateTime nextDose) {
  final double start = arcStartAngle(now);
  final double end = doseDashAngle(nextDose);
  final double sweep = (end - start) % 360;
  return sweep < 0 ? sweep + 360 : sweep;
}

/// Angular offset for doses that share the same clock minute.
///
/// A group of two sits at -1.5 and +1.5 degrees; a group of three at -3, 0,
/// and +3 degrees. The returned list is aligned with [times].
List<double> stackedDashOffsets(List<DateTime> times, {double step = 3}) {
  final List<int> order = List<int>.generate(times.length, (int index) => index)
    ..sort((int a, int b) {
      final int byTime = times[a].compareTo(times[b]);
      return byTime != 0 ? byTime : a.compareTo(b);
    });
  final List<double> offsets = List<double>.filled(times.length, 0);
  int start = 0;
  while (start < order.length) {
    int end = start;
    while (end + 1 < order.length &&
        _sameClockMinute(times[order[end + 1]], times[order[start]])) {
      end++;
    }
    final int count = end - start + 1;
    for (int index = 0; index < count; index++) {
      offsets[order[start + index]] = (index - (count - 1) / 2) * step;
    }
    start = end + 1;
  }
  return offsets;
}

bool _sameClockMinute(DateTime a, DateTime b) {
  return a.hour == b.hour && a.minute == b.minute;
}
