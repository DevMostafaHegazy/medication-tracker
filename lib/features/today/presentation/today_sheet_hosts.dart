import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/services/toast_service.dart';
import '../../../core/time/clock.dart';
import '../../../domain/entities/dose.dart';
import '../../doses/presentation/undo_dose_dialog.dart';
import '../providers/today_providers.dart';
import '../widgets/today_sheet.dart';
import '../widgets/today_sheet_body.dart';

/// Watches only the header inputs. A dose change never rebuilds the hero.
class TodayHeaderHost extends ConsumerWidget {
  const TodayHeaderHost({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final DateTime selected = ref.watch(selectedDayProvider);
    final AsyncValue<TodayData> async = ref.watch(todayDataProvider);
    return TodaySheetHeader(
      data: async.value,
      selectedDate: selected,
      today: ref.watch(clockProvider)(),
      onSelect: (DateTime date) {
        ref.read(selectedDayProvider.notifier).select(date);
      },
      onPreviousWeek: () {
        ref.read(selectedDayProvider.notifier).moveWeek(-1);
      },
      onNextWeek: () {
        ref.read(selectedDayProvider.notifier).moveWeek(1);
      },
    );
  }
}

/// Watches only the row inputs and owns the row-level Taken/Skip feedback.
class TodayBodyHost extends ConsumerWidget {
  const TodayBodyHost({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<TodayData> async = ref.watch(todayDataProvider);
    final bool noMedications = ref.watch(
      medicationsProvider.select((value) => value.value?.isEmpty ?? false),
    );
    final DoseRowFlash? flash = ref.watch(doseRowFlashStateProvider);
    if (async.hasError && !async.hasValue) {
      return _ErrorBody(onRetry: () => ref.invalidate(todayDataProvider));
    }
    return TodaySheetBody(
      data: async.value,
      noMedications: noMedications,
      flashKey: flash?.identityKey,
      flashToken: flash?.token ?? 0,
      onMark: (DoseEntry entry, DoseStatus status) =>
          _mark(context, ref, entry, status),
      onUndo: (DoseEntry entry) =>
          confirmAndUndoDose(context: context, ref: ref, entry: entry),
    );
  }

  Future<void> _mark(
    BuildContext context,
    WidgetRef ref,
    DoseEntry entry,
    DoseStatus status,
  ) async {
    ref.read(todayFreezeProvider.notifier).hold();
    try {
      final DoseLog? log = await ref
          .read(doseActionsProvider)
          .mark(entry, status);
      if (!context.mounted || log == null) return;
      final AppLocalizations l10n = context.l10n;
      final DoseEntry handled = DoseEntry(
        slot: entry.slot,
        log: log,
        now: ref.read(clockProvider)(),
      );
      toast.action(
        status == DoseStatus.taken
            ? l10n.doseMarkedTaken
            : l10n.doseMarkedSkipped,
        status == DoseStatus.taken ? l10n.undo : l10n.undoSkip,
        () {
          if (!context.mounted) return;
          confirmAndUndoDose(context: context, ref: ref, entry: handled);
        },
      );
    } on Exception {
      if (context.mounted) {
        toast.error(context.l10n.errorGeneric);
      }
    }
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(context.l10n.errorGeneric, style: context.texts.bodyMedium),
          const SizedBox(height: AppSpacing.lg),
          SecondaryButton(
            label: context.l10n.retry,
            icon: CupertinoIcons.refresh,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}
