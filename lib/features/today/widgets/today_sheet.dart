import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/localized_values.dart';
import '../../../domain/entities/dose.dart';
import '../providers/today_providers.dart';
import 'week_strip.dart';

/// Title, count, segmented progress, and the compact week strip.
class TodaySheetHeader extends StatelessWidget {
  const TodaySheetHeader({
    super.key,
    required this.data,
    required this.selectedDate,
    required this.today,
    required this.onSelect,
    required this.onPreviousWeek,
    required this.onNextWeek,
  });

  final TodayData? data;
  final DateTime selectedDate;
  final DateTime today;
  final ValueChanged<DateTime> onSelect;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final AppLocalizations l10n = context.l10n;
    final TodayData? value = data;
    final int taken = value?.taken ?? 0;
    final int total = value?.total ?? 0;
    final List<DoseEntry> entries =
        <DoseEntry>[
          if (value != null)
            for (final PeriodDoses section in value.sections)
              ...section.entries,
        ]..sort(
          (DoseEntry a, DoseEntry b) =>
              a.slot.scheduledAt.compareTo(b.slot.scheduledAt),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Expanded(
              child: Text(l10n.todayTitle, style: context.texts.headlineLarge),
            ),
            const SizedBox(width: AppSpacing.sm),
            AnimatedSwitcher(
              duration: Motion.respect(context, Motion.fast),
              switchInCurve: Motion.easeOut,
              switchOutCurve: Motion.easeIn,
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(opacity: animation, child: child);
              },
              child: Text(
                total == 0
                    ? localizedCount(context, 0)
                    : '${localizedCount(context, taken)} / ${localizedCount(context, total)}',
                key: ValueKey<String>('$taken-$total'),
                style: context.texts.labelMedium?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _ProgressSegments(entries: entries, fallbackTotal: total),
        const SizedBox(height: AppSpacing.lg),
        WeekStrip(
          selectedDate: selectedDate,
          today: today,
          onSelect: onSelect,
          onPreviousWeek: onPreviousWeek,
          onNextWeek: onNextWeek,
        ),
      ],
    );
  }
}

class _ProgressSegments extends StatelessWidget {
  const _ProgressSegments({required this.entries, required this.fallbackTotal});

  final List<DoseEntry> entries;
  final int fallbackTotal;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final int count = entries.isEmpty ? fallbackTotal : entries.length;
    final int visible = count == 0 ? 1 : count;
    return Row(
      children: <Widget>[
        for (int index = 0; index < visible; index++) ...<Widget>[
          if (index > 0) const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: AnimatedContainer(
              duration: Motion.respect(context, Motion.segmentFill),
              curve: Motion.easeOut,
              height: 3,
              decoration: ShapeDecoration(
                color: entries.isEmpty
                    ? colors.glassFill
                    : switch (entries[index].state) {
                        DoseState.taken => colors.taken,
                        DoseState.skipped => colors.skipped,
                        _ => colors.glassFill,
                      },
                shape: AppShapes.pill,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
