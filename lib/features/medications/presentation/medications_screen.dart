import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/blister_pack.dart';
import '../../../core/widgets/blister_slot.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_sheet_scaffold.dart';
import '../../../core/widgets/glass_segmented_control.dart';
import '../../../core/widgets/hero_backdrop.dart';
import '../../../core/widgets/hero_count.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/staggered_entrance.dart';
import '../../../domain/entities/medication.dart';
import '../utils/blister_mapping.dart';
import '../widgets/medication_card.dart';

/// Current, paused, and finished medications above a draggable glass sheet.
class MedicationsScreen extends ConsumerStatefulWidget {
  const MedicationsScreen({super.key});

  @override
  ConsumerState<MedicationsScreen> createState() => _MedicationsScreenState();
}

class _MedicationsScreenState extends ConsumerState<MedicationsScreen> {
  int _segment = 0;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<List<Medication>> async = ref.watch(medicationsProvider);
    final List<Medication> all = async.value ?? const <Medication>[];
    final MedicationBucket bucket = switch (_segment) {
      1 => MedicationBucket.paused,
      2 => MedicationBucket.finished,
      _ => MedicationBucket.current,
    };
    final List<Medication> filtered = all
        .where((Medication medication) => medication.bucket == bucket)
        .toList();
    final int activeCount = all
        .where(
          (Medication medication) =>
              medication.bucket == MedicationBucket.current,
        )
        .length;

    return GlassSheetScaffold(
      backdrop: const HeroBackdrop(heightFraction: 0.70),
      handleSemantics: l10n.sheetHandleSemantics,
      hero: HeroCountContent(
        label: l10n.activeMedicationsLabel,
        value: localizedCount(context, activeCount),
        caption: async.isLoading && !async.hasValue ? null : l10n.medications,
        footer: BlisterPack(
          data: blisterStripFor(all),
          allowFillAnimation: async.hasValue,
          onEmptyTap: () => context.push('/medications/new'),
          onFilledTap: (BlisterSlot slot) {
            final String? id = slot.id;
            if (id == null) return;
            context.push('/medications/$id', extra: 'medication-$id');
          },
        ),
      ),
      sheetHeader: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  l10n.medicationsTitle,
                  style: context.texts.headlineLarge,
                ),
              ),
              AppIconButton(
                icon: CupertinoIcons.add,
                tooltip: l10n.addMedication,
                glass: true,
                onPressed: () => context.push('/medications/new'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          GlassSegmentedControl(
            labels: <String>[l10n.current, l10n.paused, l10n.finished],
            selectedIndex: _segment,
            onChanged: (int index) => setState(() => _segment = index),
          ),
        ],
      ),
      sheetBody: _buildBody(context, ref, l10n, async, filtered, bucket),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    AsyncValue<List<Medication>> async,
    List<Medication> filtered,
    MedicationBucket bucket,
  ) {
    if (async.isLoading && !async.hasValue) {
      return const SkeletonList();
    }
    if (async.hasError && !async.hasValue) {
      return _EmptyWithPill(
        title: l10n.errorGeneric,
        body: l10n.errorGeneric,
        actionLabel: l10n.retry,
        onAction: () => ref.invalidate(medicationsProvider),
      );
    }
    if (filtered.isEmpty) {
      return _EmptyWithPill(
        title: _emptyTitle(l10n, bucket),
        body: l10n.medicationListEmptyBody,
        actionLabel: l10n.addMedication,
        onAction: () => context.push('/medications/new'),
      );
    }
    return AnimatedSwitcher(
      duration: Motion.respect(context, Motion.medium),
      switchInCurve: Motion.easeOut,
      switchOutCurve: Motion.easeIn,
      layoutBuilder: (Widget? current, List<Widget> previous) {
        return Stack(
          alignment: AlignmentDirectional.topStart,
          children: <Widget>[...previous, if (current != null) current],
        );
      },
      child: Column(
        key: ValueKey<String>('${bucket.name}-${filtered.length}'),
        children: <Widget>[
          for (int index = 0; index < filtered.length; index++) ...<Widget>[
            if (index > 0) const SizedBox(height: AppSpacing.sm),
            StaggeredEntrance(
              key: ValueKey<String>('card-${filtered[index].id}'),
              index: index,
              child: MedicationCard(
                medication: filtered[index],
                heroTag: 'medication-${filtered[index].id}',
                showStatus: true,
                onTap: () => context.push(
                  '/medications/${filtered[index].id}',
                  extra: 'medication-${filtered[index].id}',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _emptyTitle(AppLocalizations l10n, MedicationBucket bucket) {
    return switch (bucket) {
      MedicationBucket.current => l10n.noActiveMedications,
      MedicationBucket.paused => l10n.noPausedMedications,
      MedicationBucket.finished => l10n.noFinishedMedications,
    };
  }
}

class _EmptyWithPill extends StatelessWidget {
  const _EmptyWithPill({
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String body;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        EmptyState(
          title: title,
          body: body,
          actionLabel: actionLabel,
          onAction: onAction,
          compact: true,
        ),
      ],
    );
  }
}
