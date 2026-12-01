import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/content_providers.dart';
import '../../../domain/entities/dose.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/usecases/adherence_calculator.dart';

part 'history_providers.g.dart';

/// Selected month in the history calendar.
@Riverpod(keepAlive: true)
class SelectedMonth extends _$SelectedMonth {
  @override
  DateTime build() {
    final DateTime now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  void move(int months) {
    state = DateTime(state.year, state.month + months);
  }
}

/// Calendar and adherence data for the selected month.
@riverpod
Future<MonthHistory> historyMonth(Ref ref) async {
  final DateTime month = ref.watch(selectedMonthProvider);
  final DateTime start = DateTime(month.year, month.month);
  final DateTime end = DateTime(
    month.year,
    month.month + 1,
    0,
    23,
    59,
    59,
    999,
  );
  final List<Medication> medications = await ref.watch(
    medicationsProvider.future,
  );
  final List<DoseLog> logs = await ref.watch(
    doseLogsBetweenProvider(start, end).future,
  );
  return AdherenceCalculator.month(
    medications: medications,
    logs: logs,
    month: month,
    now: DateTime.now(),
  );
}

/// One day's dose records for history details.
@riverpod
Future<DayHistory> historyDay(Ref ref, DateTime date) async {
  final DateTime start = DateTime(date.year, date.month, date.day);
  final DateTime end = DateTime(
    date.year,
    date.month,
    date.day,
    23,
    59,
    59,
    999,
  );
  final List<Medication> medications = await ref.watch(
    medicationsProvider.future,
  );
  final List<DoseLog> logs = await ref.watch(
    doseLogsBetweenProvider(start, end).future,
  );
  return AdherenceCalculator.day(
    medications: medications,
    logs: logs,
    date: start,
    now: DateTime.now(),
  );
}
