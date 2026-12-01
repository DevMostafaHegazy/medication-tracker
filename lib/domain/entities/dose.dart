import 'medication.dart';

/// Persisted outcome for a scheduled dose.
enum DoseStatus { taken, skipped }

/// Visual state used by Today and History.
enum DoseState { taken, skipped, late, upcoming, missed }

/// A concrete occurrence generated from a medication schedule.
class DoseSlot {
  const DoseSlot({
    required this.medication,
    required this.scheduledAt,
    required this.dose,
    required this.unit,
    required this.phaseIndex,
  });

  final Medication medication;
  final DateTime scheduledAt;
  final double dose;
  final String unit;
  final int phaseIndex;

  String get identityKey =>
      '${medication.id}:${scheduledAt.millisecondsSinceEpoch}';
}

/// A recorded action or decision for a scheduled dose.
class DoseLog {
  const DoseLog({
    this.id,
    required this.medicationId,
    required this.scheduledAt,
    required this.status,
    this.takenAt,
    required this.dose,
    required this.unit,
    this.phaseIndex,
    this.stockDecremented = false,
  });

  final int? id;
  final int medicationId;
  final DateTime scheduledAt;
  final DoseStatus status;
  final DateTime? takenAt;
  final double dose;
  final String unit;
  final int? phaseIndex;

  /// True only when this taken log actually decremented pill stock.
  final bool stockDecremented;

  bool get isTaken => status == DoseStatus.taken;
}

/// A generated dose joined with its optional record.
class DoseEntry {
  const DoseEntry({required this.slot, this.log, required this.now});

  final DoseSlot slot;
  final DoseLog? log;
  final DateTime now;

  bool get isHandled => log != null;

  DoseState get state {
    if (log != null) {
      return log!.status == DoseStatus.taken
          ? DoseState.taken
          : DoseState.skipped;
    }
    if (slot.scheduledAt.isAfter(now)) return DoseState.upcoming;
    if (LocalDate.isSameDay(slot.scheduledAt, now)) return DoseState.late;
    return DoseState.missed;
  }

  /// Whether this entry belongs in an adherence denominator at [reference].
  bool get isDue {
    return !slot.scheduledAt.isAfter(referenceNow);
  }

  DateTime get referenceNow => now;
}

/// The four parts of the day used by Today.
enum DosePeriod { morning, midday, evening, night }

/// Resolves display period from a local time.
DosePeriod periodForTime(DateTime time) {
  if (time.hour < 12) return DosePeriod.morning;
  if (time.hour < 17) return DosePeriod.midday;
  if (time.hour < 21) return DosePeriod.evening;
  return DosePeriod.night;
}
