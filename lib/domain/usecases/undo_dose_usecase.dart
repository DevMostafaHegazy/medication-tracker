import '../entities/dose.dart';
import '../repositories/dose_repository.dart';

/// What happened when a dose mark was reversed.
class UndoDoseOutcome {
  const UndoDoseOutcome({
    required this.didUndo,
    this.stockRestored = false,
    this.needsReschedule = false,
    this.log,
  });

  final bool didUndo;
  final bool stockRestored;
  final bool needsReschedule;
  final DoseLog? log;

  bool get wasTaken => log?.status == DoseStatus.taken;
  bool get wasSkipped => log?.status == DoseStatus.skipped;

  static const UndoDoseOutcome noop = UndoDoseOutcome(didUndo: false);
}

/// Single domain operation for reversing a taken or skipped dose.
///
/// The repository performs the log delete and stock restore in one Drift
/// transaction, so this is safe to call twice. A future dose is reported for
/// reminder rescheduling; a passed dose is left to the existing late/missed
/// derivation.
class UndoDoseUseCase {
  const UndoDoseUseCase(this._repository);

  final DoseRepository _repository;

  Future<UndoDoseOutcome> call({
    required int medicationId,
    required DateTime scheduledAt,
    DateTime? now,
  }) async {
    final DoseLog? removed = await _repository.undo(
      medicationId: medicationId,
      scheduledAt: scheduledAt,
    );
    if (removed == null) return UndoDoseOutcome.noop;
    return UndoDoseOutcome(
      didUndo: true,
      stockRestored: removed.stockDecremented,
      needsReschedule: scheduledAt.isAfter(now ?? DateTime.now()),
      log: removed,
    );
  }
}
