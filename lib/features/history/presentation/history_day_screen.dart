import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/glass_text_action.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../domain/entities/dose.dart';
import '../../../domain/usecases/adherence_calculator.dart';
import '../../doses/presentation/undo_dose_dialog.dart';
import '../providers/history_providers.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/theme/app_shapes.dart';

/// Read-only breakdown of all doses scheduled on one day.
class HistoryDayScreen extends ConsumerWidget {
  const HistoryDayScreen({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final String locale = Localizations.localeOf(context).languageCode;
    final AsyncValue<DayHistory> async = ref.watch(historyDayProvider(date));
    return GlassPageScaffold(
      title: AppDate.date('yMMMMEEEEd', locale).format(date),
      showBack: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: _slivers(context, ref, async, l10n),
        ),
      ],
    );
  }

  Widget _slivers(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<DayHistory> async,
    AppLocalizations l10n,
  ) {
    if (!async.hasValue) {
      if (async.hasError) {
        return SliverToBoxAdapter(
          child: EmptyState(title: l10n.errorGeneric, body: l10n.errorGeneric),
        );
      }
      return const SliverToBoxAdapter(child: SkeletonList(itemCount: 2));
    }
    final DayHistory history = async.requireValue;
    if (history.entries.isEmpty) {
      return SliverToBoxAdapter(
        child: EmptyState(
          title: l10n.noDosesForDateTitle,
          body: l10n.noDosesThatDay,
        ),
      );
    }
    return SliverList.list(
      children: <Widget>[
        LightGlass(
          borderRadius: AppShapes.cardRadius,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(
            l10n.doseSummary(
              localizedCount(context, history.missedCount),
              localizedCount(context, history.skippedCount),
              localizedCount(context, history.takenCount),
            ),
            style: context.texts.bodyMedium,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        for (final DoseEntry entry in history.entries)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
            child: HistoryDoseRow(
              entry: entry,
              onUndo: () =>
                  confirmAndUndoDose(context: context, ref: ref, entry: entry),
            ),
          ),
      ],
    );
  }
}

class HistoryDoseRow extends StatelessWidget {
  const HistoryDoseRow({super.key, required this.entry, required this.onUndo});

  final DoseEntry entry;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColors colors = context.appColors;
    final AccentColor accent = AccentPalette.at(
      entry.slot.medication.accentIndex,
    );
    final DoseState state = entry.state;
    final (Color background, Color foreground, String label) = switch (state) {
      DoseState.taken => (colors.taken, colors.onTaken, l10n.taken),
      DoseState.skipped => (colors.skipped, colors.onSkipped, l10n.skipped),
      DoseState.late => (colors.late, colors.onLate, l10n.late),
      DoseState.upcoming => (colors.upcoming, colors.onUpcoming, l10n.upcoming),
      DoseState.missed => (colors.late, colors.onLate, l10n.missed),
    };
    final String locale = Localizations.localeOf(context).languageCode;
    final Color chipInk = Theme.of(context).brightness == Brightness.dark
        ? foreground
        : colors.textPrimary;
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      tint: accent.fill,
      tintStrength: 0.12,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          LightGlass(
            width: 40,
            height: 40,
            borderRadius: AppShapes.smallRadius,
            tint: accent.fill,
            tintStrength: 0.20,
            child: Center(
              child: Icon(CupertinoIcons.capsule, size: 18, color: accent.fill),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  entry.slot.medication.name,
                  style: context.texts.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  l10n.doseAtTime(
                    isolateLtr('${_dose(entry.slot.dose)} ${entry.slot.unit}'),
                    AppDate.date('jm', locale).format(entry.slot.scheduledAt),
                  ),
                  style: context.texts.bodySmall,
                ),
                if (entry.slot.medication.notes.trim().isNotEmpty) ...<Widget>[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    entry.slot.medication.notes.trim(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.texts.labelSmall,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              LightGlass(
                borderRadius: AppRadii.pillRadius,
                fill: background.withValues(alpha: 0.62),
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                child: Text(
                  label,
                  style: context.texts.labelSmall?.copyWith(
                    color: chipInk,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (state == DoseState.taken ||
                  state == DoseState.skipped) ...<Widget>[
                const SizedBox(height: AppSpacing.xs),
                GlassTextAction(
                  label: state == DoseState.taken ? l10n.undo : l10n.undoSkip,
                  height: 30,
                  onPressed: onUndo,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  static String _dose(double dose) {
    return dose == dose.roundToDouble()
        ? dose.toInt().toString()
        : dose.toStringAsFixed(1);
  }
}
