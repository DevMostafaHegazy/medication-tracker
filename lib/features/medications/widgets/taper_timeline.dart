import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/staggered_entrance.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/usecases/taper_phase_resolver.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/theme/app_shapes.dart';

/// Vertical visual timeline of a medication's taper phases.
class TaperTimeline extends StatelessWidget {
  const TaperTimeline({
    super.key,
    required this.medication,
    required this.accent,
    this.now,
  });

  final Medication medication;
  final AccentColor accent;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final List<DatedPhase> phases = TaperPhaseResolver.timeline(medication);
    final DateTime today = now ?? DateTime.now();
    final DatedPhase? current = TaperPhaseResolver.phaseAt(medication, today);
    final String locale = Localizations.localeOf(context).languageCode;
    final Color activeColor = context.appColors.taken;
    final List<DatedPhase> timeline = phases;
    final int currentIndex = current?.index ?? -1;
    final int pastCount = timeline
        .where(
          (DatedPhase phase) =>
              phase.endExclusive != null &&
              !LocalDate.dayOnlyLocal(phase.endExclusive!)
                  .isAfter(LocalDate.dayOnlyLocal(today)),
        )
        .length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            for (int index = 0; index < timeline.length; index++) ...<Widget>[
              if (index > 0) const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Container(
                  height: 4,
                  decoration: ShapeDecoration(
                    color: index < pastCount
                        ? context.appColors.textSecondary.withValues(
                            alpha: 0.32,
                          )
                        : index == currentIndex
                        ? activeColor
                        : context.appColors.glassFill,
                    shape: AppShapes.pill,
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        for (int index = 0; index < phases.length; index++)
          StaggeredEntrance(
            index: index,
            child: _PhaseRow(
              phase: phases[index],
              isLast: index == phases.length - 1,
              isCurrent: current?.index == phases[index].index,
              isPast:
                  phases[index].endExclusive != null &&
                  !LocalDate.dayOnlyLocal(phases[index].endExclusive!)
                      .isAfter(LocalDate.dayOnlyLocal(today)),
              locale: locale,
              accent: accent,
              activeColor: activeColor,
              l10n: l10n,
            ),
          ),
      ],
    );
  }
}

class _PhaseRow extends StatelessWidget {
  const _PhaseRow({
    required this.phase,
    required this.isLast,
    required this.isCurrent,
    required this.isPast,
    required this.locale,
    required this.accent,
    required this.activeColor,
    required this.l10n,
  });

  final DatedPhase phase;
  final bool isLast;
  final bool isCurrent;
  final bool isPast;
  final String locale;
  final AccentColor accent;
  final Color activeColor;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final String dateRange = phase.endExclusive == null
        ? AppDate.date('yMMMd', locale).format(phase.start)
        : '${AppDate.date('yMMMd', locale).format(phase.start)} — '
              '${AppDate.date('yMMMd', locale).format(phase.lastDay!)}';
    final String status = isCurrent
        ? l10n.currentPhase
        : isPast
        ? l10n.pastPhase
        : l10n.upcomingPhase;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            width: 34,
            child: Column(
              children: <Widget>[
                LightGlass(
                  width: 28,
                  height: 28,
                  borderRadius: const BorderRadius.all(Radius.circular(99)),
                  fill: isCurrent
                      ? activeColor
                      : isPast
                      ? colors.glassFill
                      : colors.glassFillStrong,
                  child: Center(
                    child: Icon(
                      isPast
                          ? CupertinoIcons.checkmark
                          : CupertinoIcons.capsule,
                      size: 13,
                      color: isCurrent ? colors.onTaken : colors.textSecondary,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: colors.outline,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: LightGlass(
              borderRadius: AppShapes.cardRadius,
              margin: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
              padding: const EdgeInsets.all(AppSpacing.md),
              tint: isCurrent ? accent.fill : null,
              tintStrength: isCurrent ? 0.18 : 0.08,
              fill: isPast ? colors.glassFill.withValues(alpha: 0.65) : null,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          isolateLtr(
                            '${_dose(phase.phase.dose)} ${phase.phase.unit}',
                          ),
                          textDirection: TextDirection.ltr,
                          style: context.texts.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        status,
                        style: context.texts.labelSmall?.copyWith(
                          color: isCurrent
                              ? colors.textPrimary
                              : colors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(dateRange, style: context.texts.bodySmall),
                  if (phase.phase.durationDays == null) ...<Widget>[
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      l10n.phaseOngoingDescription,
                      style: context.texts.labelSmall,
                    ),
                  ],
                ],
              ),
            ),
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
