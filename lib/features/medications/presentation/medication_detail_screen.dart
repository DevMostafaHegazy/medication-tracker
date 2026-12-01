import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../domain/entities/medication.dart';
import 'medication_detail_view.dart';

/// Medication details, phase timeline, prescriber links, and lifecycle actions.
class MedicationDetailScreen extends ConsumerWidget {
  const MedicationDetailScreen({
    super.key,
    required this.medicationId,
    this.heroTag,
  });

  final int medicationId;
  final String? heroTag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<Medication?> async = ref.watch(
      medicationProvider(medicationId),
    );
    if (async.hasError && !async.hasValue) {
      return _MessagePage(
        title: l10n.medicationDetailsTitle,
        message: l10n.errorGeneric,
      );
    }
    if (!async.hasValue) {
      return GlassPageScaffold(
        title: l10n.medicationDetailsTitle,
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
      return _MessagePage(
        title: l10n.medicationDetailsTitle,
        message: l10n.errorNotFound,
      );
    }
    return MedicationDetailsView(medication: medication, heroTag: heroTag);
  }
}

class _MessagePage extends StatelessWidget {
  const _MessagePage({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return GlassPageScaffold(
      title: title,
      showBack: true,
      slivers: <Widget>[
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.screen),
            child: Text(message),
          ),
        ),
      ],
    );
  }
}
