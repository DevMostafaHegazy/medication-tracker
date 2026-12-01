import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/data/database/app_database.dart';
import 'package:medication_tracker/data/repositories/dose_repository.dart';
import 'package:medication_tracker/data/repositories/medication_repository.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/domain/repositories/dose_repository.dart';
import 'package:medication_tracker/domain/repositories/medication_repository.dart';

Medication _medication({int? pillsRemaining}) {
  return Medication(
    name: 'Prednisone',
    startDate: DateTime(2026, 1, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60],
    pillsRemaining: pillsRemaining,
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 5, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
  );
}

void main() {
  test('undo restores stock atomically only when it was decremented', () async {
    final AppDatabase db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final MedicationRepository medications = MedicationRepositoryImpl(db);
    final DoseRepository doses = DoseRepositoryImpl(db);
    final int medicationId = await medications.save(
      _medication(pillsRemaining: 5),
    );
    final Medication tracked = (await medications.getById(medicationId))!;
    final DateTime scheduledAt = DateTime(2026, 1, 2, 8);

    final DoseLog? taken = await doses.record(
      medication: tracked,
      scheduledAt: scheduledAt,
      status: DoseStatus.taken,
      dose: 5,
      unit: 'mg',
      actedAt: scheduledAt,
    );
    expect(taken?.stockDecremented, isTrue);
    expect((await medications.getById(medicationId))?.pillsRemaining, 4);

    final DoseLog? undone = await doses.undo(
      medicationId: medicationId,
      scheduledAt: scheduledAt,
    );
    expect(undone?.status, DoseStatus.taken);
    expect(undone?.stockDecremented, isTrue);
    expect((await medications.getById(medicationId))?.pillsRemaining, 5);

    final DoseLog? second = await doses.undo(
      medicationId: medicationId,
      scheduledAt: scheduledAt,
    );
    expect(second, isNull);
    expect((await medications.getById(medicationId))?.pillsRemaining, 5);
  });

  test('untracked pills and skipped doses never change stock', () async {
    final AppDatabase db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final MedicationRepository medications = MedicationRepositoryImpl(db);
    final DoseRepository doses = DoseRepositoryImpl(db);
    final int medicationId = await medications.save(_medication());
    final Medication medication = (await medications.getById(medicationId))!;
    final DateTime scheduledAt = DateTime(2026, 1, 2, 8);

    final DoseLog? taken = await doses.record(
      medication: medication,
      scheduledAt: scheduledAt,
      status: DoseStatus.taken,
      dose: 5,
      unit: 'mg',
      actedAt: scheduledAt,
    );
    expect(taken?.stockDecremented, isFalse);
    expect((await medications.getById(medicationId))?.pillsRemaining, isNull);
    await doses.undo(medicationId: medicationId, scheduledAt: scheduledAt);

    final DoseLog? skipped = await doses.record(
      medication: medication,
      scheduledAt: scheduledAt,
      status: DoseStatus.skipped,
      dose: 5,
      unit: 'mg',
      actedAt: scheduledAt,
    );
    expect(skipped?.stockDecremented, isFalse);
    await doses.undo(medicationId: medicationId, scheduledAt: scheduledAt);
    expect((await medications.getById(medicationId))?.pillsRemaining, isNull);
  });
}
