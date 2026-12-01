import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/directional_chevron.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/usecases/taper_phase_resolver.dart';
import '../utils/schedule_summary.dart';

/// A light-glass medication row with a thin accent tint. Never a solid card.
class MedicationCard extends StatelessWidget {
  const MedicationCard({
    super.key,
    required this.medication,
    required this.onTap,
    this.heroTag,
    this.showStatus = false,
    this.interactive = true,
  });

  final Medication medication;
  final VoidCallback onTap;
  final String? heroTag;
  final bool showStatus;
  final bool interactive;

  @override
  Widget build(BuildContext context) {
    final AccentColor accent = AccentPalette.at(medication.accentIndex);
    final AppLocalizations l10n = context.l10n;
    final String locale = Localizations.localeOf(context).languageCode;
    final DatedPhase? active = TaperPhaseResolver.currentPhase(medication);
    final MedicationPhase? phase =
        active?.phase ??
        (medication.phases.isEmpty ? null : medication.phases.first);
    final Widget card = interactive
        ? PressScale(
            onTap: onTap,
            child: _surface(context, accent, l10n, locale, phase),
          )
        : _surface(context, accent, l10n, locale, phase);
    if (heroTag == null) return card;
    return Hero(tag: heroTag!, child: card);
  }

  Widget _surface(
    BuildContext context,
    AccentColor accent,
    AppLocalizations l10n,
    String locale,
    MedicationPhase? phase,
  ) {
    final AppColors colors = context.appColors;
    return LightGlass(
      width: double.infinity,
      borderRadius: AppShapes.cardRadius,
      tint: accent.fill,
      tintStrength: 0.12,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: ShapeDecoration(
              color: accent.fill.withValues(alpha: 0.15),
              shape: AppShapes.small,
            ),
            child: Center(
              child: Icon(CupertinoIcons.capsule, size: 21, color: accent.fill),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        medication.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.texts.titleMedium,
                      ),
                    ),
                    if (showStatus &&
                        medication.bucket != MedicationBucket.current)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: AppSpacing.xs,
                        ),
                        child: LightGlass(
                          borderRadius: AppRadii.pillRadius,
                          tint: accent.fill,
                          tintStrength: 0.22,
                          padding: const EdgeInsetsDirectional.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 3,
                          ),
                          child: Text(
                            medication.bucket == MedicationBucket.paused
                                ? l10n.paused
                                : l10n.finished,
                            style: context.texts.labelSmall?.copyWith(
                              color: colors.textPrimary,
                              fontWeight: FontWeight.w700,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                if (phase != null)
                  Text(
                    isolateLtr('${formatDose(phase.dose)} ${phase.unit}'),
                    textDirection: TextDirection.ltr,
                    style: context.texts.titleSmall?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                const SizedBox(height: 2),
                Text(
                  scheduleSummary(medication, l10n, locale),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.bodySmall?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                if (medication.pillsRemaining != null) ...<Widget>[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.pillsLeft(
                      localizedCount(context, medication.pillsRemaining!),
                    ),
                    style: context.texts.labelSmall?.copyWith(
                      color: accent.fill,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (interactive) ...<Widget>[
            const SizedBox(width: AppSpacing.sm),
            DirectionalChevron(size: 16, color: colors.textSecondary),
          ],
        ],
      ),
    );
  }
}
