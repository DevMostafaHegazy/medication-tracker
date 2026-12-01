import '../entities/dose.dart';
import '../entities/medication.dart';
import 'dose_schedule_builder.dart';

/// Calendar-level outcome for one day.
enum DayHistoryStatus { taken, skipped, missed, upcoming, none }

/// A generated day of doses with joined logs and a compact summary.
class DayHistory {
  const DayHistory({
    required this.date,
    required this.entries,
    required this.status,
    required this.takenCount,
    required this.skippedCount,
    required this.missedCount,
  });

  final DateTime date;
  final List<DoseEntry> entries;
  final DayHistoryStatus status;
  final int takenCount;
  final int skippedCount;
  final int missedCount;

  int get dueCount => takenCount + skippedCount + missedCount;
  bool get hasDoses => entries.isNotEmpty;
}

/// Month summary used by the history screen and report helpers.
class MonthHistory {
  const MonthHistory({
    required this.month,
    required this.days,
    required this.takenCount,
    required this.skippedCount,
    required this.missedCount,
    required this.adherence,
  });

  final DateTime month;
  final List<DayHistory> days;
  final int takenCount;
  final int skippedCount;
  final int missedCount;

  /// Taken divided by all due doses. Null when no dose is due yet.
  final double? adherence;

  DayHistory? dayFor(DateTime date) {
    for (final DayHistory day in days) {
      if (LocalDate.isSameDay(day.date, date)) return day;
    }
    return null;
  }
}

/// Joins generated schedules with logs and computes adherence.
abstract final class AdherenceCalculator {
  static MonthHistory month({
    required List<Medication> medications,
    required List<DoseLog> logs,
    required DateTime month,
    required DateTime now,
  }) {
    final DateTime first = DateTime(month.year, month.month);
    final DateTime last = DateTime(month.year, month.month + 1, 0);
    final Map<String, DoseLog> logsByDose = _indexLogs(logs);
    final List<DayHistory> days = <DayHistory>[];
    int taken = 0;
    int skipped = 0;
    int missed = 0;

    for (
      DateTime day = first;
      !day.isAfter(last);
      day = day.add(const Duration(days: 1))
    ) {
      final List<DoseSlot> slots = DoseScheduleBuilder.slotsBetween(
        medications,
        day,
        day,
      );
      final List<DoseEntry> entries = _entries(slots, logsByDose, now);
      final _Counts counts = _counts(entries, day, now);
      taken += counts.taken;
      skipped += counts.skipped;
      missed += counts.missed;
      if (entries.isNotEmpty) {
        days.add(
          DayHistory(
            date: day,
            entries: entries,
            status: _status(counts, entries, now, day),
            takenCount: counts.taken,
            skippedCount: counts.skipped,
            missedCount: counts.missed,
          ),
        );
      }
    }

    final int due = taken + skipped + missed;
    return MonthHistory(
      month: first,
      days: days,
      takenCount: taken,
      skippedCount: skipped,
      missedCount: missed,
      adherence: due == 0 ? null : taken / due,
    );
  }

  static DayHistory day({
    required List<Medication> medications,
    required List<DoseLog> logs,
    required DateTime date,
    required DateTime now,
  }) {
    final List<DoseSlot> slots = DoseScheduleBuilder.slotsBetween(
      medications,
      date,
      date,
    );
    final List<DoseEntry> entries = _entries(slots, _indexLogs(logs), now);
    final _Counts counts = _counts(entries, LocalDate.dayOnlyLocal(date), now);
    return DayHistory(
      date: LocalDate.dayOnlyLocal(date),
      entries: entries,
      status: _status(counts, entries, now, LocalDate.dayOnlyLocal(date)),
      takenCount: counts.taken,
      skippedCount: counts.skipped,
      missedCount: counts.missed,
    );
  }

  static Map<String, DoseLog> _indexLogs(List<DoseLog> logs) {
    return <String, DoseLog>{
      for (final DoseLog log in logs)
        '${log.medicationId}:${log.scheduledAt.millisecondsSinceEpoch}': log,
    };
  }

  static List<DoseEntry> _entries(
    List<DoseSlot> slots,
    Map<String, DoseLog> logs,
    DateTime now,
  ) {
    return slots
        .map(
          (DoseSlot slot) => DoseEntry(
            slot: slot,
            log:
                logs['${slot.medication.id}:${slot.scheduledAt.millisecondsSinceEpoch}'],
            now: now,
          ),
        )
        .toList();
  }

  static _Counts _counts(List<DoseEntry> entries, DateTime day, DateTime now) {
    int taken = 0;
    int skipped = 0;
    int missed = 0;
    for (final DoseEntry entry in entries) {
      if (entry.log != null) {
        if (entry.log!.isTaken) {
          taken++;
        } else {
          skipped++;
        }
      } else if (!entry.slot.scheduledAt.isAfter(now)) {
        missed++;
      }
    }
    return _Counts(taken: taken, skipped: skipped, missed: missed);
  }

  static DayHistoryStatus _status(
    _Counts counts,
    List<DoseEntry> entries,
    DateTime now,
    DateTime day,
  ) {
    if (entries.isEmpty) return DayHistoryStatus.none;
    if (counts.missed > 0) return DayHistoryStatus.missed;
    if (counts.skipped > 0) return DayHistoryStatus.skipped;
    if (counts.taken > 0 && counts.taken == counts.taken + counts.skipped) {
      final bool anyFuture = entries.any(
        (DoseEntry entry) => entry.slot.scheduledAt.isAfter(now),
      );
      if (anyFuture && LocalDate.isSameDay(day, now)) {
        return DayHistoryStatus.upcoming;
      }
      return DayHistoryStatus.taken;
    }
    if (entries.any((DoseEntry e) => e.slot.scheduledAt.isAfter(now))) {
      return DayHistoryStatus.upcoming;
    }
    return DayHistoryStatus.none;
  }
}

class _Counts {
  const _Counts({
    required this.taken,
    required this.skipped,
    required this.missed,
  });

  final int taken;
  final int skipped;
  final int missed;
}
