import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../domain/entities/medication.dart';
import '../providers/medication_actions.dart';
import '../../../core/services/toast_service.dart';

/// Pause, resume, and finish controls.
class MedicationDetailActions extends ConsumerWidget {
  const MedicationDetailActions({super.key, required this.medication});

  final Medication medication;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    Future<void> change(MedicationStatus status) async {
      Haptics.tap();
      try {
        await ref
            .read(medicationActionsProvider)
            .setStatus(medication.id!, status);
      } on Exception {
        if (context.mounted) {
          toast.error(l10n.errorGeneric);
        }
        return;
      }
      if (context.mounted) {
        final String message = switch (status) {
          MedicationStatus.active => l10n.medicationResumed,
          MedicationStatus.paused => l10n.medicationPaused,
          MedicationStatus.finished => l10n.medicationFinished,
        };
        toast.success(message);
      }
    }

    if (medication.status == MedicationStatus.paused) {
      return PrimaryButton(
        label: l10n.resume,
        icon: CupertinoIcons.play,
        onPressed: () => change(MedicationStatus.active),
      );
    }
    if (medication.status == MedicationStatus.finished) {
      return const SizedBox.shrink();
    }
    return Row(
      children: <Widget>[
        Expanded(
          child: SecondaryButton(
            label: l10n.pause,
            icon: CupertinoIcons.pause,
            expand: true,
            onPressed: () => change(MedicationStatus.paused),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: SecondaryButton(
            label: l10n.finish,
            icon: CupertinoIcons.checkmark_circle,
            expand: true,
            onPressed: () => change(MedicationStatus.finished),
          ),
        ),
      ],
    );
  }
}
