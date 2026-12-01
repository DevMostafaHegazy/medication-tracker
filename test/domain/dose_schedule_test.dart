import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/domain/usecases/dose_schedule_builder.dart';

Medication _medication({
  MedicationScheduleType type = MedicationScheduleType.fixed,
  List<int> times = const <int>[8 * 60, 20 * 60],
  Set<int> weekdays = const <int>{DateTime.monday, DateTime.wednesday},
  int interval = 8,
  DateTime? start,
  DateTime? end,
}) {
  return Medication(
    id: 3,
    name: 'Test',
    startDate: start ?? DateTime(2026, 3, 2),
    endDate: end,
    status: MedicationStatus.active,
    scheduleType: type,
    times: times,
    intervalHours: interval,
    weekdays: weekdays,
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 5, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 3, 1),
    updatedAt: DateTime(2026, 3, 1),
  );
}

void main() {
  test('fixed schedule returns each time sorted on the day', () {
    final List<DoseSlot> slots = DoseScheduleBuilder.slotsForDate(
      _medication(times: const <int>[20 * 60, 8 * 60]),
      DateTime(2026, 3, 2),
    );
    expect(slots, hasLength(2));
    expect(slots.first.scheduledAt.hour, 8);
    expect(slots.last.scheduledAt.hour, 20);
    expect(slots.first.dose, 5);
  });

  test('weekly schedule only emits selected weekdays', () {
    expect(
      DoseScheduleBuilder.slotsForDate(
        _medication(type: MedicationScheduleType.weekly),
        DateTime(2026, 3, 2),
      ),
      hasLength(2),
    );
    expect(
      DoseScheduleBuilder.slotsForDate(
        _medication(type: MedicationScheduleType.weekly),
        DateTime(2026, 3, 3),
      ),
      isEmpty,
    );
  });

  test('interval schedule repeats continuously from the first time', () {
    final List<DoseSlot> slots = DoseScheduleBuilder.slotsForDate(
      _medication(
        type: MedicationScheduleType.interval,
        times: const <int>[6 * 60],
        interval: 8,
      ),
      DateTime(2026, 3, 2),
    );
    expect(slots.map((DoseSlot slot) => slot.scheduledAt.hour).toList(), <int>[
      6,
      14,
      22,
    ]);
    final List<DoseSlot> nextDay = DoseScheduleBuilder.slotsForDate(
      _medication(
        type: MedicationScheduleType.interval,
        times: const <int>[6 * 60],
        interval: 8,
      ),
      DateTime(2026, 3, 3),
    );
    expect(nextDay.first.scheduledAt.hour, 6);
  });

  test('end date is inclusive and no slot exists afterwards', () {
    final Medication medication = _medication(end: DateTime(2026, 3, 2));
    expect(
      DoseScheduleBuilder.slotsForDate(medication, DateTime(2026, 3, 2)),
      isNotEmpty,
    );
    expect(
      DoseScheduleBuilder.slotsForDate(medication, DateTime(2026, 3, 3)),
      isEmpty,
    );
  });
}
