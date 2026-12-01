import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../core/utils/app_date_format.dart';

/// Selectable weekday capsule.
class ScheduleDayChip extends StatelessWidget {
  const ScheduleDayChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    return PressScale(
      hapticType: HapticType.select,
      scale: 0.94,
      onTap: onTap,
      child: LightGlass(
        width: 42,
        height: 42,
        borderRadius: AppRadii.pillRadius,
        selected: selected,
        tint: selected ? colors.primary : null,
        tintStrength: 0.42,
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.fade,
            style: context.texts.labelSmall?.copyWith(
              color: selected ? colors.onPrimary : colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

/// Editable time capsule with optional removal.
class ScheduleTimeChip extends StatelessWidget {
  const ScheduleTimeChip({
    super.key,
    required this.minutes,
    required this.locale,
    required this.onEdit,
    required this.onRemove,
  });

  final int minutes;
  final String locale;
  final VoidCallback onEdit;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    return PressScale(
      onTap: onEdit,
      scale: 0.96,
      child: LightGlass(
        height: 42,
        borderRadius: AppRadii.pillRadius,
        padding: const EdgeInsetsDirectional.only(
          start: AppSpacing.md,
          end: AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              AppDate.date(
                'jm',
                locale,
              ).format(DateTime(2024, 1, 1, minutes ~/ 60, minutes % 60)),
              style: context.texts.labelMedium?.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (onRemove != null)
              Tooltip(
                message: context.l10n.remove,
                child: PressScale(
                  scale: 0.9,
                  onTap: onRemove,
                  child: SizedBox.square(
                    dimension: 32,
                    child: Icon(
                      CupertinoIcons.xmark,
                      size: 14,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              )
            else
              const SizedBox(width: AppSpacing.sm),
          ],
        ),
      ),
    );
  }
}
