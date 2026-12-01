import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/pill_3d.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/usecases/taper_phase_resolver.dart';
import '../utils/schedule_summary.dart';

/// Red hero header for the medication details page.
class MedicationHeroHeader extends StatelessWidget {
  const MedicationHeroHeader({
    super.key,
    required this.medication,
    required this.accent,
    required this.current,
  });

  final Medication medication;
  final AccentColor accent;
  final DatedPhase? current;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final AppLocalizations l10n = context.l10n;
    final MedicationPhase? phase =
        current?.phase ??
        (medication.phases.isEmpty ? null : medication.phases.first);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.hero,
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(AppRadii.sheet),
        ),
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  medication.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.headlineLarge?.copyWith(
                    color: colors.onHero,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  l10n.currentDose,
                  style: context.texts.labelSmall?.copyWith(
                    color: colors.onHeroSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    phase == null
                        ? l10n.notScheduled
                        : isolateLtr('${formatDose(phase.dose)} ${phase.unit}'),
                    textDirection: TextDirection.ltr,
                    style: context.texts.displayMedium?.copyWith(
                      color: colors.onHero,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -2,
                    ),
                  ),
                ),
                if (current != null) ...<Widget>[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.phaseCount(
                      localizedCount(context, current!.index + 1),
                      localizedCount(context, medication.phases.length),
                    ),
                    style: context.texts.labelMedium?.copyWith(
                      color: colors.onHeroSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Padding(
            padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
            child: Pill3D(width: 44, accent: accent.fill),
          ),
        ],
      ),
    );
  }
}
