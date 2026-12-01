import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/domain/usecases/taper_phase_resolver.dart';

Medication _taper({
  MedicationStatus status = MedicationStatus.active,
  DateTime? statusChangedAt,
  DateTime? endDate,
}) {
  return Medication(
    id: 1,
    name: 'Prednisone',
    startDate: DateTime(2026, 1, 1),
    endDate: endDate,
    status: status,
    statusChangedAt: statusChangedAt,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60],
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 40, unit: 'mg', durationDays: 5),
      MedicationPhase(dose: 30, unit: 'mg', durationDays: 5),
      MedicationPhase(dose: 20, unit: 'mg', durationDays: 5),
      MedicationPhase(dose: 10, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
  );
}

void main() {
  group('TaperPhaseResolver phase boundaries', () {
    test('first phase includes its start and final day', () {
      expect(
        TaperPhaseResolver.phaseAt(_taper(), DateTime(2026, 1, 1))!.index,
        0,
      );
      expect(
        TaperPhaseResolver.phaseAt(_taper(), DateTime(2026, 1, 5))!.index,
        0,
      );
      expect(
        TaperPhaseResolver.phaseAt(_taper(), DateTime(2026, 1, 5))!.phase.dose,
        40,
      );
    });

    test('next phase begins exactly after the previous duration', () {
      expect(
        TaperPhaseResolver.phaseAt(_taper(), DateTime(2026, 1, 6))!.index,
        1,
      );
      expect(
        TaperPhaseResolver.phaseAt(_taper(), DateTime(2026, 1, 6))!.phase.dose,
        30,
      );
      expect(
        TaperPhaseResolver.phaseAt(_taper(), DateTime(2026, 1, 10))!.index,
        1,
      );
      expect(
        TaperPhaseResolver.phaseAt(_taper(), DateTime(2026, 1, 11))!.index,
        2,
      );
    });

    test('last phase with an open duration continues into the future', () {
      final DatedPhase? phase = TaperPhaseResolver.phaseAt(
        _taper(),
        DateTime(2032, 7, 4),
      );
      expect(phase, isNotNull);
      expect(phase!.index, 3);
      expect(phase.phase.dose, 10);
      expect(phase.endExclusive, isNull);
    });

    test('a finite final phase ends and returns no phase afterwards', () {
      final Medication medication = _taper().copyWith(
        phases: const <MedicationPhase>[
          MedicationPhase(dose: 20, unit: 'mg', durationDays: 5),
          MedicationPhase(dose: 10, unit: 'mg', durationDays: 5),
        ],
      );
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 10))!.index,
        1,
      );
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 11)),
        isNull,
      );
    });
  });

  group('TaperPhaseResolver status and date guards', () {
    test('returns null before the medication start date', () {
      expect(
        TaperPhaseResolver.phaseAt(_taper(), DateTime(2025, 12, 31)),
        isNull,
      );
    });

    test('returns null after the medication end date', () {
      final Medication medication = _taper(endDate: DateTime(2026, 1, 20));
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 20)),
        isNotNull,
      );
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 21)),
        isNull,
      );
    });

    test('returns null while paused on the pause date and later', () {
      final Medication medication = _taper(
        status: MedicationStatus.paused,
        statusChangedAt: DateTime(2026, 1, 7),
      );
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 6)),
        isNotNull,
      );
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 7)),
        isNull,
      );
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 8)),
        isNull,
      );
    });

    test('a paused medication without a timestamp has no active phase', () {
      final Medication medication = _taper(status: MedicationStatus.paused);
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 2)),
        isNull,
      );
    });

    test('a finished medication has no phase after finishing', () {
      final Medication medication = _taper(
        status: MedicationStatus.finished,
        statusChangedAt: DateTime(2026, 1, 8),
      );
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 7)),
        isNotNull,
      );
      expect(
        TaperPhaseResolver.phaseAt(medication, DateTime(2026, 1, 8)),
        isNull,
      );
    });
  });

  group('TaperPhaseResolver timeline', () {
    test('keeps all phases with inclusive dates', () {
      final List<DatedPhase> timeline = TaperPhaseResolver.timeline(_taper());
      expect(timeline, hasLength(4));
      expect(timeline.first.lastDay, DateTime(2026, 1, 5));
      expect(timeline[1].start, DateTime(2026, 1, 6));
      expect(timeline.last.endExclusive, isNull);
    });

    test('steady medication with one phase resolves the same dose', () {
      final Medication steady = Medication(
        id: 2,
        name: 'Metformin',
        startDate: DateTime(2026, 2, 1),
        status: MedicationStatus.active,
        scheduleType: MedicationScheduleType.fixed,
        times: const <int>[9 * 60],
        accentIndex: 1,
        phases: const <MedicationPhase>[
          MedicationPhase(dose: 500, unit: 'mg', durationDays: null),
        ],
        createdAt: DateTime(2026, 2, 1),
        updatedAt: DateTime(2026, 2, 1),
      );
      expect(
        TaperPhaseResolver.phaseAt(steady, DateTime(2026, 2, 1))!.phase.dose,
        500,
      );
      expect(
        TaperPhaseResolver.phaseAt(steady, DateTime(2027, 2, 1))!.phase.dose,
        500,
      );
    });
  });
}
