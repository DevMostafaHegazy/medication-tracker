import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/features/today/utils/clock_math.dart';

void main() {
  test('hands follow the real time at 02:36:00', () {
    final DateTime time = DateTime(2026, 12, 1, 2, 36);

    expect(hourHandAngle(time), closeTo(78, 1e-9));
    expect(minuteHandAngle(time), closeTo(216, 1e-9));
    expect(secondHandAngle(time), closeTo(0, 1e-9));
  });

  test('second hand includes milliseconds', () {
    final DateTime time = DateTime(2026, 12, 1, 2, 36, 15, 500);

    expect(secondHandAngle(time), closeTo(93, 1e-9));
    expect(minuteHandAngle(time), closeTo(217.5, 1e-9));
  });

  test('a dose at 08:00 sits exactly on 240 degrees', () {
    expect(doseDashAngle(DateTime(2026, 12, 1, 8)), closeTo(240, 1e-9));
  });

  test('a dose at 20:30 maps to 255 degrees on the 12-hour dial', () {
    expect(doseDashAngle(DateTime(2026, 12, 1, 20, 30)), closeTo(255, 1e-9));
  });

  test('a dose at 12:00 sits at 0 degrees', () {
    expect(doseDashAngle(DateTime(2026, 12, 1, 12)), closeTo(0, 1e-9));
  });

  test('rim arc sweep from 02:47 to 08:00 is 157.5 degrees', () {
    expect(
      arcSweepDegrees(DateTime(2026, 12, 1, 2, 47), DateTime(2026, 12, 1, 8)),
      closeTo(157.5, 1e-9),
    );
  });

  test('doses at the same clock minute stack at three degree offsets', () {
    final List<DateTime> times = <DateTime>[
      DateTime(2026, 12, 1, 8),
      DateTime(2026, 12, 1, 8),
      DateTime(2026, 12, 1, 8),
      DateTime(2026, 12, 1, 9),
    ];

    expect(stackedDashOffsets(times), <double>[-3, 0, 3, 0]);
  });
}
