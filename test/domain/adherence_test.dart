import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/domain/usecases/adherence_calculator.dart';

Medication _medication() {
  return Medication(
    id: 1,
    name: 'Test',
    startDate: DateTime(2026, 1, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60, 20 * 60],
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 1, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
  );
}

DoseLog _log(DateTime scheduledAt, DoseStatus status) {
  return DoseLog(
    medicationId: 1,
    scheduledAt: scheduledAt,
    status: status,
    takenAt: scheduledAt,
    dose: 1,
    unit: 'mg',
  );
}

void main() {
  test('month adherence counts taken, skipped, and missed due doses', () {
    final DateTime now = DateTime(2026, 1, 3, 9);
    final MonthHistory history = AdherenceCalculator.month(
      medications: <Medication>[_medication()],
      logs: <DoseLog>[
        _log(DateTime(2026, 1, 1, 8), DoseStatus.taken),
        _log(DateTime(2026, 1, 1, 20), DoseStatus.taken),
        _log(DateTime(2026, 1, 2, 8), DoseStatus.taken),
        _log(DateTime(2026, 1, 2, 20), DoseStatus.skipped),
      ],
      month: DateTime(2026, 1),
      now: now,
    );
    expect(history.takenCount, 3);
    expect(history.skippedCount, 1);
    expect(history.missedCount, 1);
    expect(history.adherence, closeTo(0.6, 0.0001));
    expect(
      history.dayFor(DateTime(2026, 1, 1))!.status,
      DayHistoryStatus.taken,
    );
    expect(
      history.dayFor(DateTime(2026, 1, 2))!.status,
      DayHistoryStatus.skipped,
    );
    expect(
      history.dayFor(DateTime(2026, 1, 3))!.status,
      DayHistoryStatus.missed,
    );
  });

  test('future doses do not lower adherence', () {
    final Medication medication = Medication(
      id: 1,
      name: 'Test',
      startDate: DateTime(2026, 1, 30),
      status: MedicationStatus.active,
      scheduleType: MedicationScheduleType.fixed,
      times: const <int>[8 * 60, 20 * 60],
      accentIndex: 0,
      phases: const <MedicationPhase>[
        MedicationPhase(dose: 1, unit: 'mg', durationDays: null),
      ],
      createdAt: DateTime(2026, 1, 30),
      updatedAt: DateTime(2026, 1, 30),
    );
    final MonthHistory history = AdherenceCalculator.month(
      medications: <Medication>[medication],
      logs: <DoseLog>[
        _log(DateTime(2026, 1, 30, 8), DoseStatus.taken),
        _log(DateTime(2026, 1, 30, 20), DoseStatus.taken),
      ],
      month: DateTime(2026, 1),
      now: DateTime(2026, 1, 30, 22),
    );
    expect(history.adherence, 1);
  });

  test('day without medication has an empty read-only detail', () {
    final DayHistory day = AdherenceCalculator.day(
      medications: const <Medication>[],
      logs: const <DoseLog>[],
      date: DateTime(2026, 2, 1),
      now: DateTime(2026, 2, 1, 12),
    );
    expect(day.entries, isEmpty);
    expect(day.status, DayHistoryStatus.none);
  });
}
