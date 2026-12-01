import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/services/toast_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/utils/localized_values.dart';
import '../../../domain/entities/dose.dart';
import '../../../domain/usecases/undo_dose_usecase.dart';
import '../../medications/utils/schedule_summary.dart';
import '../../today/providers/today_providers.dart';
import 'undo_dose_dialog_view.dart';

/// Opens the warning dialog and only performs the undo after explicit confirm.
Future<void> confirmAndUndoDose({
  required BuildContext context,
  required WidgetRef ref,
  required DoseEntry entry,
}) async {
  final bool confirmed = await showUndoDoseDialog(
    context: context,
    entry: entry,
  );
  if (!confirmed || !context.mounted) return;
  try {
    final UndoDoseOutcome outcome = await ref
        .read(doseActionsProvider)
        .undo(entry);
    if (!context.mounted || !outcome.didUndo) return;
    Haptics.success();
    toast.success(context.l10n.doseRestored);
  } on Exception {
    if (context.mounted) toast.error(context.l10n.undoDoseFailed);
  }
}

Future<bool> showUndoDoseDialog({
  required BuildContext context,
  required DoseEntry entry,
}) async {
  final AppLocalizations l10n = context.l10n;
  final String language = Localizations.localeOf(context).languageCode;
  final bool taken = entry.log?.status != DoseStatus.skipped;
  final String dose = isolateLtr(
    '${formatDose(entry.slot.dose)} ${entry.slot.unit}',
  );
  final String time = isolateLtr(
    AppDate.date(
      'jm',
      language,
    ).format(entry.log?.takenAt ?? entry.slot.scheduledAt),
  );
  Haptics.warning();
  final bool? result = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: AppPalette.black.withValues(alpha: 0.30),
    transitionDuration: Motion.respect(context, Motion.fast),
    pageBuilder: (BuildContext dialogContext, _, _) {
      return UndoDoseDialog(
        title: taken ? l10n.undoDoseTitle : l10n.undoSkipTitle,
        message: taken
            ? l10n.undoDoseBody(entry.slot.medication.name, dose, time)
            : l10n.undoSkipBody,
        cancelLabel: l10n.cancel,
        confirmLabel: taken ? l10n.undoDoseConfirm : l10n.undoSkipConfirm,
        destructive: taken,
      );
    },
    transitionBuilder:
        (BuildContext context, Animation<double> animation, _, Widget child) {
          final CurvedAnimation curved = CurvedAnimation(
            parent: animation,
            curve: Motion.dialogCurve,
            reverseCurve: Motion.easeIn,
          );
          return FadeTransition(
            opacity: curved,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.96, end: 1).animate(curved),
              child: child,
            ),
          );
        },
  );
  return result ?? false;
}
