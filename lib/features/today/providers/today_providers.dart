import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/providers/sync_service.dart';
import '../../../core/services/alert_ids.dart';
import '../../../core/services/notification_payload.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/time/clock.dart';
import '../../../domain/entities/dose.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/repositories/dose_repository.dart';
import '../../../domain/usecases/dose_schedule_builder.dart';
import '../../../domain/usecases/undo_dose_usecase.dart';

part 'today_providers.g.dart';

/// Currently selected day in the Today week strip.
@Riverpod(keepAlive: true)
class SelectedDay extends _$SelectedDay {
  @override
  DateTime build() => ref.watch(clockProvider)();

  void select(DateTime date) {
    state = DateTime(date.year, date.month, date.day);
  }

  void moveWeek(int delta) {
    state = state.add(Duration(days: delta * 7));
  }
}

/// A period section on Today.
class PeriodDoses {
  const PeriodDoses({required this.period, required this.entries});

  final DosePeriod period;
  final List<DoseEntry> entries;
}

/// Fully joined data needed to render Today.
class TodayData {
  const TodayData({
    required this.date,
    required this.sections,
    required this.total,
    required this.taken,
  });

  final DateTime date;
  final List<PeriodDoses> sections;
  final int total;
  final int taken;

  bool get isEmpty =>
      sections.every((PeriodDoses section) => section.entries.isEmpty);

  double get progress => total == 0 ? 0 : taken / total;
}

/// Joins medication schedules and the selected day's logs.
@riverpod
Future<TodayData> todayData(Ref ref) async {
  final DateTime selected = ref.watch(selectedDayProvider);
  final DateTime now = ref.watch(clockProvider)();
  final List<Medication> medications = await ref.watch(
    medicationsProvider.future,
  );
  final DateTime start = DateTime(selected.year, selected.month, selected.day);
  final DateTime end = DateTime(
    selected.year,
    selected.month,
    selected.day,
    23,
    59,
    59,
    999,
  );
  final List<DoseLog> logs = await ref.watch(
    doseLogsBetweenProvider(start, end).future,
  );
  final Map<String, DoseLog> logsByDose = <String, DoseLog>{
    for (final DoseLog log in logs)
      '${log.medicationId}:${log.scheduledAt.millisecondsSinceEpoch}': log,
  };
  final List<DoseSlot> allSlots = <DoseSlot>[
    for (final Medication medication in medications)
      ...DoseScheduleBuilder.slotsForDate(medication, selected),
  ]..sort((DoseSlot a, DoseSlot b) => a.scheduledAt.compareTo(b.scheduledAt));
  final List<DoseEntry> entries = allSlots
      .map(
        (DoseSlot slot) => DoseEntry(
          slot: slot,
          log:
              logsByDose['${slot.medication.id}:${slot.scheduledAt.millisecondsSinceEpoch}'],
          now: now,
        ),
      )
      .toList();
  final List<PeriodDoses> sections = <PeriodDoses>[
    for (final DosePeriod period in DosePeriod.values)
      PeriodDoses(
        period: period,
        entries: entries
            .where(
              (DoseEntry entry) =>
                  periodForTime(entry.slot.scheduledAt) == period,
            )
            .toList(),
      ),
  ]..removeWhere((PeriodDoses section) => section.entries.isEmpty);
  return TodayData(
    date: start,
    sections: sections,
    total: entries.length,
    taken: entries
        .where((DoseEntry entry) => entry.state == DoseState.taken)
        .length,
  );
}

/// A row-level Taken/Skip asks the hero to hold its previous snapshot while
/// the bottom sheet animates. It never rebuilds the page.
@Riverpod(keepAlive: true)
class TodayFreeze extends _$TodayFreeze {
  @override
  int build() => 0;

  void hold() => state++;
}

/// The most recent main-isolate dose action, used by the hero and toast Undo.
class LastDoseActionState {
  const LastDoseActionState({required this.entry, required this.status});

  final DoseEntry entry;
  final DoseStatus status;
}

/// Kept only in the main isolate; background notification actions never touch
/// this provider.
@Riverpod(keepAlive: true)
class LastDoseAction extends _$LastDoseAction {
  @override
  LastDoseActionState? build() => null;

  void set(DoseEntry entry, DoseStatus status) {
    state = LastDoseActionState(entry: entry, status: status);
  }

  void clear() {
    state = null;
  }
}

/// A one-shot brightness lift requested for a single dose row by the day arc.
class DoseRowFlash {
  const DoseRowFlash({required this.identityKey, required this.token});

  final String identityKey;
  final int token;
}

@Riverpod(keepAlive: true)
class DoseRowFlashState extends _$DoseRowFlashState {
  @override
  DoseRowFlash? build() => null;

  void flash(String identityKey) {
    state = DoseRowFlash(
      identityKey: identityKey,
      token: (state?.token ?? 0) + 1,
    );
  }
}

/// Business actions for a dose; UI only handles presentation feedback.
@Riverpod(keepAlive: true)
DoseActions doseActions(Ref ref) => DoseActions(ref);

/// Writes a dose outcome and refreshes reminders in the background.
class DoseActions {
  DoseActions(this._ref);

  final Ref _ref;
  final Set<String> _undoing = <String>{};

  Future<DoseLog?> mark(DoseEntry entry, DoseStatus status) async {
    if (entry.isHandled) return entry.log;
    final DoseRepository repository = _ref.read(doseRepositoryProvider);
    final DoseLog? log = await repository.record(
      medication: entry.slot.medication,
      scheduledAt: entry.slot.scheduledAt,
      status: status,
      dose: entry.slot.dose,
      unit: entry.slot.unit,
      phaseIndex: entry.slot.phaseIndex,
      actedAt: _ref.read(clockProvider)(),
    );
    if (log == null) return null;
    try {
      final int medicationId = entry.slot.medication.id!;
      await NotificationService.instance.cancelDoseAlerts(
        doseKeyFor(medicationId, entry.slot.scheduledAt),
      );
      await NotificationService.instance.cancelDose(
        NotificationPayload.doseBaseId(medicationId, entry.slot.scheduledAt),
      );
    } on Object {
      // The database write remains the source of truth.
    }
    _ref
        .read(lastDoseActionProvider.notifier)
        .set(
          DoseEntry(
            slot: entry.slot,
            log: log,
            now: _ref.read(clockProvider)(),
          ),
          log.status,
        );
    unawaited(_ref.read(syncServiceProvider).sync());
    return log;
  }

  Future<UndoDoseOutcome> undo(DoseEntry entry) async {
    final int? medicationId = entry.slot.medication.id;
    if (medicationId == null || !entry.isHandled) {
      return UndoDoseOutcome.noop;
    }
    final String key = entry.slot.identityKey;
    if (!_undoing.add(key)) return UndoDoseOutcome.noop;
    try {
      final UndoDoseOutcome outcome = await UndoDoseUseCase(
        _ref.read(doseRepositoryProvider),
      ).call(medicationId: medicationId, scheduledAt: entry.slot.scheduledAt);
      if (!outcome.didUndo) return outcome;
      try {
        await NotificationService.instance.cancelDoseAlerts(
          doseKeyFor(medicationId, entry.slot.scheduledAt),
        );
        await NotificationService.instance.cancelDose(
          NotificationPayload.doseBaseId(medicationId, entry.slot.scheduledAt),
        );
      } on Object {
        // Rescheduling below remains authoritative.
      }
      unawaited(
        _ref
            .read(syncServiceProvider)
            .sync(checkRefills: outcome.stockRestored),
      );
      final LastDoseActionState? last = _ref.read(lastDoseActionProvider);
      if (last?.entry.slot.identityKey == key) {
        _ref.read(lastDoseActionProvider.notifier).clear();
      }
      return outcome;
    } finally {
      _undoing.remove(key);
    }
  }
}
