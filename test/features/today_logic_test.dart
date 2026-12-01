import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/theme/motion.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/today/utils/today_hero.dart';

Medication _medication() {
  return Medication(
    id: 7,
    name: 'Prednisone',
    startDate: DateTime(2026, 11, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60, 14 * 60],
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 5, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 11, 1),
    updatedAt: DateTime(2026, 11, 1),
  );
}

DoseEntry _entry(DateTime when, {DoseStatus? status, int medicationId = 7}) {
  final Medication medication = _medication().copyWith(id: medicationId);
  return DoseEntry(
    slot: DoseSlot(
      medication: medication,
      scheduledAt: when,
      dose: 5,
      unit: 'mg',
      phaseIndex: 0,
    ),
    log: status == null
        ? null
        : DoseLog(
            medicationId: medicationId,
            scheduledAt: when,
            status: status,
            dose: 5,
            unit: 'mg',
          ),
    now: when,
  );
}

void main() {
  group('countdownFor', () {
    final DateTime now = DateTime(2026, 11, 30, 7, 45);

    test('minutes only while under an hour', () {
      final DoseCountdown value = countdownFor(
        DateTime(2026, 11, 30, 8, 0),
        now,
      );
      expect(value.late, isFalse);
      expect(value.hasHours, isFalse);
      expect(value.minutes, 15);
    });

    test('hours and minutes over an hour', () {
      final DoseCountdown value = countdownFor(
        DateTime(2026, 11, 30, 14, 0),
        now,
      );
      expect(value.late, isFalse);
      expect(value.hours, 6);
      expect(value.minutes, 15);
    });

    test('minutes late after the scheduled instant', () {
      final DoseCountdown value = countdownFor(
        DateTime(2026, 11, 30, 7, 40),
        now,
      );
      expect(value.late, isTrue);
      expect(value.hours, 0);
      expect(value.minutes, 5);
    });

    test('rounds seconds up so zero is never shown while waiting', () {
      final DoseCountdown value = countdownFor(
        DateTime(2026, 11, 30, 7, 45, 20),
        now,
      );
      expect(value.minutes, 1);
    });
  });

  group('resolveTodayHero', () {
    test('picks the first unhandled dose even when input is unsorted', () {
      final DoseEntry later = _entry(
        DateTime(2026, 11, 30, 14, 0),
        status: DoseStatus.taken,
      );
      final DoseEntry next = _entry(DateTime(2026, 11, 30, 8, 0));
      final DoseEntry first = _entry(
        DateTime(2026, 11, 30, 6, 0),
        status: DoseStatus.skipped,
      );
      final TodayHeroModel model = resolveTodayHero(
        entries: <DoseEntry>[later, next, first],
        taken: 1,
        total: 3,
      );
      expect(model.kind, TodayHeroKind.nextDose);
      expect(model.next, same(next));
    });

    test('done when every dose is handled', () {
      final TodayHeroModel model = resolveTodayHero(
        entries: <DoseEntry>[
          _entry(DateTime(2026, 11, 30, 8, 0), status: DoseStatus.taken),
          _entry(DateTime(2026, 11, 30, 14, 0), status: DoseStatus.taken),
        ],
        taken: 2,
        total: 2,
      );
      expect(model.kind, TodayHeroKind.done);
      expect(model.taken, 2);
      expect(model.total, 2);
    });

    test('no doses for an empty day', () {
      final TodayHeroModel model = resolveTodayHero(
        entries: const <DoseEntry>[],
        taken: 0,
        total: 0,
      );
      expect(model.kind, TodayHeroKind.noDoses);
    });
  });

  group('sheet detent snapping', () {
    test('chooses the nearest detent without velocity', () {
      expect(
        Motion.snapSheetDetent(position: 0.49, velocity: 0),
        closeTo(0, 0.0001),
      );
      expect(
        Motion.snapSheetDetent(position: 0.51, velocity: 0),
        closeTo(1, 0.0001),
      );
    });

    test('velocity projection carries a small flick to the next detent', () {
      expect(
        Motion.snapSheetDetent(position: 0.30, velocity: 2.5),
        closeTo(1, 0.0001),
      );
      expect(
        Motion.snapSheetDetent(position: 0.70, velocity: -2.5),
        closeTo(0, 0.0001),
      );
    });

    test('normalized sheet velocity flips the drag direction', () {
      expect(Motion.sheetVelocity(400, 200), closeTo(-2, 0.0001));
      expect(Motion.sheetVelocity(-400, 200), closeTo(2, 0.0001));
      expect(Motion.sheetVelocity(400, 0), 0);
    });
  });
}
