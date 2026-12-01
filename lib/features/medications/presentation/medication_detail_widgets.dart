import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/directional_chevron.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/usecases/taper_phase_resolver.dart';
import '../utils/schedule_summary.dart';
import '../../../core/theme/app_shapes.dart';

/// Current dose and active phase summary.
class MedicationFactsGrid extends StatelessWidget {
  const MedicationFactsGrid({
    super.key,
    required this.medication,
    required this.current,
    required this.accent,
  });

  final Medication medication;
  final DatedPhase? current;
  final AccentColor accent;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final MedicationPhase? phase =
        current?.phase ??
        (medication.phases.isEmpty ? null : medication.phases.first);
    return Row(
      children: <Widget>[
        Expanded(
          child: _Fact(
            label: l10n.currentDose,
            value: phase == null
                ? l10n.notScheduled
                : isolateLtr('${formatDose(phase.dose)} ${phase.unit}'),
            accent: accent,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _Fact(
            label: l10n.currentPhase,
            value: current == null
                ? l10n.notScheduled
                : l10n.phaseCount(
                    localizedCount(context, current!.index + 1),
                    localizedCount(context, medication.phases.length),
                  ),
            accent: accent,
          ),
        ),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value, required this.accent});

  final String label;
  final String value;
  final AccentColor accent;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      tint: accent.fill,
      tintStrength: 0.16,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: context.texts.labelSmall?.copyWith(
              color: colors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: context.texts.titleMedium?.copyWith(
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Solid information section used on medication details.
class MedicationInfoSection extends StatelessWidget {
  const MedicationInfoSection({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LightGlass(
      width: double.infinity,
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: context.texts.titleMedium),
          const SizedBox(height: AppSpacing.lg),
          child,
        ],
      ),
    );
  }
}

/// Labelled fact row with optional navigation.
class MedicationDetailRow extends StatelessWidget {
  const MedicationDetailRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget content = Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 18, color: context.appColors.textSecondary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(label, style: context.texts.labelSmall),
                const SizedBox(height: AppSpacing.xxs),
                Text(value, style: context.texts.bodyMedium),
              ],
            ),
          ),
          if (onTap != null)
            DirectionalChevron(
              size: 14,
              color: context.appColors.textSecondary,
            ),
        ],
      ),
    );
    if (onTap == null) return content;
    return PressScale(onTap: onTap, child: content);
  }
}

/// Contextual status notice.
class MedicationNotice extends StatelessWidget {
  const MedicationNotice({super.key, required this.text, required this.icon});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      tint: context.appColors.upcoming,
      tintStrength: 0.22,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 18, color: context.appColors.onUpcoming),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              text,
              style: context.texts.bodySmall?.copyWith(
                color: context.appColors.onUpcoming,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
