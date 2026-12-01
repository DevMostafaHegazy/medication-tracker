import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../domain/entities/medication.dart';
import 'medication_form_screen.dart';

/// Add or edit a medication, including schedule and taper phases.
class MedicationEditScreen extends ConsumerWidget {
  const MedicationEditScreen({
    super.key,
    this.medicationId,
    this.initialVisitId,
  });

  final int? medicationId;
  final int? initialVisitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    if (medicationId == null) {
      return MedicationFormScreen(initialVisitId: initialVisitId);
    }
    final AsyncValue<Medication?> async = ref.watch(
      medicationProvider(medicationId!),
    );
    if (async.hasError && !async.hasValue) {
      return GlassPageScaffold(
        title: l10n.editMedicationTitle,
        showBack: true,
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.screen),
              child: Text(l10n.errorGeneric),
            ),
          ),
        ],
      );
    }
    if (!async.hasValue) {
      return GlassPageScaffold(
        title: l10n.editMedicationTitle,
        showBack: true,
        slivers: <Widget>[
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.screen),
            sliver: const SliverToBoxAdapter(child: SkeletonList()),
          ),
        ],
      );
    }
    final Medication? medication = async.requireValue;
    if (medication == null) {
      return GlassPageScaffold(
        title: l10n.editMedicationTitle,
        showBack: true,
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.screen),
              child: Text(l10n.errorNotFound),
            ),
          ),
        ],
      );
    }
    return MedicationFormScreen(medication: medication);
  }
}
