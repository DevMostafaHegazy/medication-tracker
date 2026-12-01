import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/time/clock.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/sheet_progress.dart';
import '../../../core/widgets/staggered_entrance.dart';
import '../../../domain/entities/dose.dart';
import '../../../domain/entities/visit.dart';
import '../providers/today_providers.dart';
import 'dose_row.dart';
import 'today_sheet_parts.dart';

/// All of today's doses, the empty row, and the expanded-only next visit.
class TodaySheetBody extends ConsumerWidget {
  const TodaySheetBody({
    super.key,
    required this.data,
    required this.onMark,
    required this.onUndo,
    this.noMedications = false,
    this.flashKey,
    this.flashToken = 0,
  });

  final TodayData? data;
  final Future<void> Function(DoseEntry entry, DoseStatus status) onMark;
  final Future<void> Function(DoseEntry entry) onUndo;
  final bool noMedications;
  final String? flashKey;
  final int flashToken;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TodayData? value = data;
    if (value == null) {
      return const TodayLoadingRows();
    }
    final List<DoseEntry> entries =
        <DoseEntry>[
          for (final PeriodDoses section in value.sections) ...section.entries,
        ]..sort(
          (DoseEntry a, DoseEntry b) =>
              a.slot.scheduledAt.compareTo(b.slot.scheduledAt),
        );
    if (entries.isEmpty) {
      return _EmptySheetBody(noMedications: noMedications);
    }
    final List<Visit> visits = ref.watch(visitsProvider).value ?? <Visit>[];
    final DateTime now = ref.watch(clockProvider)();
    Visit? nextVisit;
    for (final Visit visit in visits) {
      final DateTime? date = visit.nextVisitDate;
      if (date == null ||
          date.isBefore(DateTime(now.year, now.month, now.day))) {
        continue;
      }
      if (nextVisit == null || date.isBefore(nextVisit.nextVisitDate!)) {
        nextVisit = visit;
      }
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
      child: RepaintBoundary(
        child: Column(
          key: ValueKey<String>(
            '${value.date.year}-${value.date.month}-${value.date.day}',
          ),
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (int index = 0; index < entries.length; index++) ...<Widget>[
              if (index > 0) const SizedBox(height: AppSpacing.sm),
              StaggeredEntrance(
                key: ValueKey<String>(entries[index].slot.identityKey),
                index: index,
                child: GlassConfig.isLite
                    ? DoseRow(
                        entry: entries[index],
                        flashToken: flashKey == entries[index].slot.identityKey
                            ? flashToken
                            : 0,
                        onTaken: () => onMark(entries[index], DoseStatus.taken),
                        onSkipped: () =>
                            onMark(entries[index], DoseStatus.skipped),
                        onUndo: () => onUndo(entries[index]),
                      )
                    : SheetSpreadRow(
                        index: index,
                        child: DoseRow(
                          entry: entries[index],
                          flashToken:
                              flashKey == entries[index].slot.identityKey
                              ? flashToken
                              : 0,
                          onTaken: () =>
                              onMark(entries[index], DoseStatus.taken),
                          onSkipped: () =>
                              onMark(entries[index], DoseStatus.skipped),
                          onUndo: () => onUndo(entries[index]),
                        ),
                      ),
              ),
            ],
            if (nextVisit != null) ...<Widget>[
              const SizedBox(height: AppSpacing.lg),
              SheetProgressReveal(
                threshold: Motion.sheetExtraFadeStart,
                child: NextVisitRow(visit: nextVisit),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _EmptySheetBody extends StatelessWidget {
  const _EmptySheetBody({required this.noMedications});

  final bool noMedications;

  @override
  Widget build(BuildContext context) {
    if (!noMedications) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(top: AppSpacing.xl),
        child: Text(
          context.l10n.noDosesTodayBody,
          style: context.texts.bodyMedium?.copyWith(
            color: context.appColors.textPrimary,
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.xl),
      child: LightGlass(
        borderRadius: AppShapes.cardRadius,
        padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
        child: Row(
          children: <Widget>[
            Icon(
              CupertinoIcons.moon_stars,
              size: 20,
              color: context.appColors.textSecondary,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.l10n.noDosesTodayRow,
                style: context.texts.bodyMedium?.copyWith(
                  color: context.appColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
