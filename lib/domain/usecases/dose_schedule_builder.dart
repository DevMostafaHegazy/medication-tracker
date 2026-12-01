import '../entities/dose.dart';
import '../entities/medication.dart';
import 'taper_phase_resolver.dart';

/// Builds exact dose occurrences from all three schedule types.
abstract final class DoseScheduleBuilder {
  /// Doses for [date] after applying the medication's current active phase.
  static List<DoseSlot> slotsForDate(Medication medication, DateTime date) {
    final DateTime day = LocalDate.dayOnlyLocal(date);
    final DatedPhase? active = TaperPhaseResolver.phaseAt(medication, day);
    if (active == null) return const <DoseSlot>[];

    final List<DateTime> occurrences = List<DateTime>.of(
      switch (medication.scheduleType) {
        MedicationScheduleType.fixed => _fixedTimes(medication, day),
        MedicationScheduleType.weekly => _weeklyTimes(medication, day),
        MedicationScheduleType.interval => _intervalTimes(medication, day),
      },
    );
    occurrences.sort();
    return occurrences
        .map(
          (DateTime time) => DoseSlot(
            medication: medication,
            scheduledAt: time,
            dose: active.phase.dose,
            unit: active.phase.unit,
            phaseIndex: active.index,
          ),
        )
        .toList(growable: false);
  }

  /// All doses in an inclusive date range.
  static List<DoseSlot> slotsBetween(
    Iterable<Medication> medications,
    DateTime start,
    DateTime end,
  ) {
    final DateTime first = LocalDate.dayOnlyLocal(start);
    final DateTime last = LocalDate.dayOnlyLocal(end);
    final List<DoseSlot> result = <DoseSlot>[];
    for (final Medication medication in medications) {
      for (
        DateTime day = first;
        !day.isAfter(last);
        day = day.add(const Duration(days: 1))
      ) {
        result.addAll(slotsForDate(medication, day));
      }
    }
    result.sort(
      (DoseSlot a, DoseSlot b) => a.scheduledAt.compareTo(b.scheduledAt),
    );
    return result;
  }

  static List<DateTime> _fixedTimes(Medication medication, DateTime day) {
    return medication.times
        .map((int minutes) => LocalDate.atMinutes(day, minutes))
        .toList();
  }

  static List<DateTime> _weeklyTimes(Medication medication, DateTime day) {
    if (!medication.weekdays.contains(day.weekday)) {
      return const <DateTime>[];
    }
    return _fixedTimes(medication, day);
  }

  static List<DateTime> _intervalTimes(Medication medication, DateTime day) {
    if (medication.times.isEmpty || medication.intervalHours <= 0) {
      return const <DateTime>[];
    }
    final DateTime startDay = LocalDate.dayOnlyLocal(medication.startDate);
    final DateTime anchor = LocalDate.atMinutes(
      startDay,
      medication.times.first,
    );
    final DateTime dayStart = day;
    final DateTime dayEnd = LocalDate.endOfDayLocal(day);
    final int step = medication.intervalHours * Duration.minutesPerHour;
    if (step <= 0) return const <DateTime>[];

    int index = 0;
    if (dayStart.isAfter(anchor)) {
      final int minutes = dayStart.difference(anchor).inMinutes;
      index = (minutes / step).ceil();
    }
    DateTime cursor = anchor.add(Duration(minutes: step * index));
    final List<DateTime> result = <DateTime>[];
    while (!cursor.isAfter(dayEnd)) {
      if (!cursor.isBefore(dayStart)) result.add(cursor);
      cursor = cursor.add(Duration(minutes: step));
    }
    return result;
  }
}
