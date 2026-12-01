import '../entities/dose.dart';
import '../entities/medication.dart';

/// Storage contract for taken and skipped dose records.
abstract interface class DoseRepository {
  Stream<List<DoseLog>> watchBetween(DateTime start, DateTime end);

  Future<List<DoseLog>> between(DateTime start, DateTime end);

  Future<DoseLog?> find(int medicationId, DateTime scheduledAt);

  /// Inserts the decision and decrements the pill count for taken doses.
  Future<DoseLog?> record({
    required Medication medication,
    required DateTime scheduledAt,
    required DoseStatus status,
    required double dose,
    required String unit,
    int? phaseIndex,
    DateTime? actedAt,
  });

  /// Reverses a mark atomically. Restores stock only when the stored log says
  /// it was actually decremented. Returns the removed log, or null when the
  /// dose is already pending (idempotent).
  Future<DoseLog?> undo({
    required int medicationId,
    required DateTime scheduledAt,
  });
}
