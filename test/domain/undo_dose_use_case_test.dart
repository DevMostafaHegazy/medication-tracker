import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/domain/repositories/dose_repository.dart';
import 'package:medication_tracker/domain/usecases/undo_dose_usecase.dart';

class _FakeDoseRepository implements DoseRepository {
  DoseLog? removed;

  @override
  Future<DoseLog?> undo({
    required int medicationId,
    required DateTime scheduledAt,
  }) async {
    final DoseLog? result = removed;
    removed = null;
    return result;
  }

  @override
  Stream<List<DoseLog>> watchBetween(DateTime start, DateTime end) =>
      const Stream<List<DoseLog>>.empty();

  @override
  Future<List<DoseLog>> between(DateTime start, DateTime end) async =>
      const <DoseLog>[];

  @override
  Future<DoseLog?> find(int medicationId, DateTime scheduledAt) async => null;

  @override
  Future<DoseLog?> record({
    required Medication medication,
    required DateTime scheduledAt,
    required DoseStatus status,
    required double dose,
    required String unit,
    int? phaseIndex,
    DateTime? actedAt,
  }) async => null;
}

Medication _medication() {
  return Medication(
    id: 1,
    name: 'Test',
    startDate: DateTime(2026, 1, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60],
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 1, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
  );
}

DoseLog _log(
  DateTime scheduledAt, {
  bool stockDecremented = false,
  DoseStatus status = DoseStatus.taken,
}) {
  return DoseLog(
    medicationId: 1,
    scheduledAt: scheduledAt,
    status: status,
    takenAt: scheduledAt,
    dose: 1,
    unit: 'mg',
    stockDecremented: stockDecremented,
  );
}

void main() {
  test('future undos request a reschedule and past undos do not', () async {
    final DateTime scheduledAt = DateTime(2026, 1, 2, 8);
    final _FakeDoseRepository repository = _FakeDoseRepository()
      ..removed = _log(scheduledAt, stockDecremented: true);
    final UndoDoseUseCase useCase = UndoDoseUseCase(repository);

    final UndoDoseOutcome future = await useCase(
      medicationId: 1,
      scheduledAt: scheduledAt,
      now: DateTime(2026, 1, 2, 7),
    );
    expect(future.didUndo, isTrue);
    expect(future.needsReschedule, isTrue);
    expect(future.stockRestored, isTrue);

    repository.removed = _log(scheduledAt);
    final UndoDoseOutcome past = await useCase(
      medicationId: 1,
      scheduledAt: scheduledAt,
      now: DateTime(2026, 1, 2, 9),
    );
    expect(past.didUndo, isTrue);
    expect(past.needsReschedule, isFalse);
    expect(past.stockRestored, isFalse);
  });

  test('undo is idempotent and only restores tracked stock', () async {
    final DateTime scheduledAt = DateTime(2026, 1, 2, 8);
    final _FakeDoseRepository repository = _FakeDoseRepository()
      ..removed = _log(scheduledAt, stockDecremented: true);
    final UndoDoseUseCase useCase = UndoDoseUseCase(repository);

    expect(
      (await useCase(
        medicationId: 1,
        scheduledAt: scheduledAt,
        now: DateTime(2026, 1, 2, 7),
      )).didUndo,
      isTrue,
    );
    expect(
      (await useCase(
        medicationId: 1,
        scheduledAt: scheduledAt,
        now: DateTime(2026, 1, 2, 7),
      )).didUndo,
      isFalse,
    );

    repository.removed = _log(scheduledAt, status: DoseStatus.skipped);
    final UndoDoseOutcome skipped = await useCase(
      medicationId: 1,
      scheduledAt: scheduledAt,
      now: DateTime(2026, 1, 2, 7),
    );
    expect(skipped.wasSkipped, isTrue);
    expect(skipped.stockRestored, isFalse);
  });

  test('an undone dose derives upcoming or late without a missed log', () {
    final DateTime scheduledAt = DateTime(2026, 1, 2, 8);
    final DoseSlot slot = DoseSlot(
      medication: _medication(),
      scheduledAt: scheduledAt,
      dose: 1,
      unit: 'mg',
      phaseIndex: 0,
    );
    final DoseEntry future = DoseEntry(
      slot: slot,
      now: DateTime(2026, 1, 2, 7),
    );
    final DoseEntry past = DoseEntry(slot: slot, now: DateTime(2026, 1, 2, 9));
    expect(future.state, DoseState.upcoming);
    expect(past.state, DoseState.late);
    expect(future.log, isNull);
    expect(past.log, isNull);
  });
}
