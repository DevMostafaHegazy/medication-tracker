import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/today/presentation/widgets/day_arc_math.dart';

Medication _medication() {
  return Medication(
    id: 1,
    name: 'Aspirin',
    startDate: DateTime(2026, 11, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[12 * 60],
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 1, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 11, 1),
    updatedAt: DateTime(2026, 11, 1),
  );
}

DoseEntry _entry({
  required DateTime scheduledAt,
  required DateTime now,
  DoseStatus? status,
}) {
  return DoseEntry(
    slot: DoseSlot(
      medication: _medication(),
      scheduledAt: scheduledAt,
      dose: 1,
      unit: 'mg',
      phaseIndex: 0,
    ),
    log: status == null
        ? null
        : DoseLog(
            medicationId: 1,
            scheduledAt: scheduledAt,
            status: status,
            dose: 1,
            unit: 'mg',
          ),
    now: now,
  );
}

void main() {
  group('DayArcMath time mapping', () {
    test('maps the visible window from 04:00 to 24:00', () {
      expect(DayArcMath.fractionForMinutes(4 * 60), 0);
      expect(DayArcMath.fractionForMinutes(12 * 60), closeTo(0.4, 0.0001));
      expect(
        DayArcMath.fractionForMinutes(23 * 60 + 59),
        closeTo(0.9992, 0.001),
      );
      expect(DayArcMath.fractionForMinutes(24 * 60), 1);
    });

    test('clamps doses outside the window to the nearest end', () {
      expect(DayArcMath.fractionForMinutes(2 * 60), 0);
      expect(DayArcMath.fractionForMinutes(25 * 60), 1);
      expect(DayArcMath.fractionForMinutes(-60), 0);
    });

    test('mirrors the arc for RTL', () {
      const Size size = Size(320, 96);
      final Offset left = DayArcMath.pointOnArc(
        fraction: 0,
        size: size,
        rtl: false,
      );
      final Offset right = DayArcMath.pointOnArc(
        fraction: 0,
        size: size,
        rtl: true,
      );
      expect(left.dx, lessThan(size.width / 2));
      expect(right.dx, greaterThan(size.width / 2));
      expect(left.dy, closeTo(right.dy, 0.001));
    });

    test('past portion follows the selected day', () {
      final DateTime now = DateTime(2026, 12, 1, 12);
      expect(
        DayArcMath.pastFraction(selectedDay: DateTime(2026, 12, 1), now: now),
        closeTo(0.4, 0.0001),
      );
      expect(
        DayArcMath.pastFraction(selectedDay: DateTime(2026, 11, 30), now: now),
        1,
      );
      expect(
        DayArcMath.pastFraction(selectedDay: DateTime(2026, 12, 2), now: now),
        0,
      );
    });
  });

  test('overlapping marks get distinct radial offsets', () {
    final List<double> offsets = DayArcMath.stackedRadialOffsets(<double>[
      0.5,
      0.502,
      0.8,
    ]);
    expect(offsets[0], isNot(offsets[1]));
    expect(offsets[2], 0);
    final List<double> triple = DayArcMath.stackedRadialOffsets(<double>[
      0.25,
      0.25,
      0.25,
    ]);
    expect(triple, <double>[-6, 0, 6]);
  });

  test('dose mark states map taken, upcoming, late, and skipped', () {
    final DateTime now = DateTime(2026, 12, 1, 10);
    expect(
      dayArcMarkStateFor(
        _entry(
          scheduledAt: DateTime(2026, 12, 1, 9),
          now: now,
          status: DoseStatus.taken,
        ),
      ),
      DayArcMarkState.taken,
    );
    expect(
      dayArcMarkStateFor(
        _entry(
          scheduledAt: DateTime(2026, 12, 1, 9),
          now: now,
          status: DoseStatus.skipped,
        ),
      ),
      DayArcMarkState.skipped,
    );
    expect(
      dayArcMarkStateFor(
        _entry(scheduledAt: DateTime(2026, 12, 1, 11), now: now),
      ),
      DayArcMarkState.upcoming,
    );
    expect(
      dayArcMarkStateFor(
        _entry(scheduledAt: DateTime(2026, 12, 1, 9), now: now),
      ),
      DayArcMarkState.late,
    );
    expect(
      dayArcMarkStateFor(
        _entry(scheduledAt: DateTime(2026, 11, 30, 9), now: now),
      ),
      DayArcMarkState.late,
    );
  });

  test('Undo returns a taken mark to its schedule-derived state', () {
    final DateTime scheduled = DateTime(2026, 12, 1, 9);
    final DateTime now = DateTime(2026, 12, 1, 10);
    final DoseEntry taken = _entry(
      scheduledAt: scheduled,
      now: now,
      status: DoseStatus.taken,
    );
    expect(dayArcMarkStateFor(taken), DayArcMarkState.taken);
    final DoseEntry undone = _entry(scheduledAt: scheduled, now: now);
    expect(dayArcMarkStateFor(undone), DayArcMarkState.late);
    final DoseEntry future = _entry(
      scheduledAt: DateTime(2026, 12, 1, 11),
      now: now,
    );
    expect(dayArcMarkStateFor(future), DayArcMarkState.upcoming);
  });
}
