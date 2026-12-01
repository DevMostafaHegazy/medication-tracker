import '../../../domain/entities/dose.dart';

/// The three possible hero states on Today.
enum TodayHeroKind { nextDose, done, noDoses }

/// Pure result used by the Today hero.
class TodayHeroModel {
  const TodayHeroModel({
    required this.kind,
    required this.taken,
    required this.total,
    this.next,
  });

  final TodayHeroKind kind;
  final int taken;
  final int total;
  final DoseEntry? next;
}

/// Picks the first unhandled dose in chronological order. Taken and skipped
/// doses are both handled; a past unhandled dose becomes the late dose.
TodayHeroModel resolveTodayHero({
  required List<DoseEntry> entries,
  required int taken,
  required int total,
}) {
  if (entries.isEmpty) {
    return TodayHeroModel(
      kind: TodayHeroKind.noDoses,
      taken: taken,
      total: total,
    );
  }
  final List<DoseEntry> sorted = List<DoseEntry>.of(entries)
    ..sort(
      (DoseEntry a, DoseEntry b) =>
          a.slot.scheduledAt.compareTo(b.slot.scheduledAt),
    );
  for (final DoseEntry entry in sorted) {
    if (!entry.isHandled) {
      return TodayHeroModel(
        kind: TodayHeroKind.nextDose,
        taken: taken,
        total: total,
        next: entry,
      );
    }
  }
  return TodayHeroModel(kind: TodayHeroKind.done, taken: taken, total: total);
}

/// Difference between now and a dose time, split into whole-screen parts.
class DoseCountdown {
  const DoseCountdown({
    required this.hours,
    required this.minutes,
    required this.late,
  });

  /// Zero when the countdown is under an hour.
  final int hours;

  /// Minutes part, 0..59.
  final int minutes;
  final bool late;

  bool get hasHours => hours > 0;

  int get totalMinutes => hours * 60 + minutes;
}

/// Counts down to [due]; once the instant passes, the same parts represent
/// minutes late. Seconds round up so a countdown never shows 0 while waiting.
DoseCountdown countdownFor(DateTime due, DateTime now) {
  final Duration difference = due.difference(now);
  final bool late = !difference.isNegative && difference == Duration.zero
      ? true
      : difference.isNegative;
  final int seconds = difference.inSeconds.abs();
  final int totalMinutes = seconds == 0 ? 0 : (seconds + 59) ~/ 60;
  return DoseCountdown(
    hours: totalMinutes ~/ 60,
    minutes: totalMinutes % 60,
    late: late,
  );
}
