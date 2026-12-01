import '../../../core/l10n/l10n.dart';
import '../../../domain/entities/medication.dart';
import '../../../core/utils/app_date_format.dart';

/// Localized, human-readable schedule summaries shared by cards and PDFs.
String scheduleSummary(
  Medication medication,
  AppLocalizations l10n,
  String locale,
) {
  final List<int> times = List<int>.from(medication.times)..sort();
  final String timeText = times
      .map(
        (int minutes) => AppDate.date(
          'jm',
          locale,
        ).format(DateTime(2024, 1, 1, minutes ~/ 60, minutes % 60)),
      )
      .join(', ');
  switch (medication.scheduleType) {
    case MedicationScheduleType.fixed:
      return l10n.scheduleSummaryFixed(timeText);
    case MedicationScheduleType.interval:
      final String first = times.isEmpty
          ? ''
          : AppDate.date(
              'jm',
              locale,
            ).format(DateTime(2024, 1, 1, times.first ~/ 60, times.first % 60));
      final String hours = AppDate.number(locale)
          .format(medication.intervalHours);
      return l10n.scheduleSummaryInterval(hours, first);
    case MedicationScheduleType.weekly:
      final List<int> days = medication.weekdays.toList()..sort();
      final String separator = locale.startsWith('ar') ? '، ' : ', ';
      final String names = days
          .map((int day) => _weekdayName(l10n, day))
          .join(separator);
      return l10n.scheduleSummaryWeekly(names, timeText);
  }
}

String _weekdayName(AppLocalizations l10n, int weekday) {
  return switch (weekday) {
    DateTime.monday => l10n.monday,
    DateTime.tuesday => l10n.tuesday,
    DateTime.wednesday => l10n.wednesday,
    DateTime.thursday => l10n.thursday,
    DateTime.friday => l10n.friday,
    DateTime.saturday => l10n.saturday,
    _ => l10n.sunday,
  };
}

/// Formats a numeric dose without trailing zeroes.
String formatDose(double dose) {
  return dose == dose.roundToDouble()
      ? dose.toInt().toString()
      : dose.toStringAsFixed(1);
}
