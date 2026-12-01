import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/press_scale.dart';

class WeekDayCell extends StatelessWidget {
  const WeekDayCell({
    super.key,
    required this.date,
    required this.isSelected,
    required this.isToday,
    required this.weekday,
    required this.language,
    required this.onTap,
  });

  final DateTime date;
  final bool isSelected;
  final bool isToday;
  final String weekday;
  final String language;
  final ValueChanged<DateTime> onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColors colors = context.appColors;
    final String readable = AppDate.date('yMMMMd', language).format(date);
    return Semantics(
      button: true,
      selected: isSelected,
      label: l10n.dayPickerSemantics(readable),
      child: PressScale(
        hapticType: HapticType.select,
        onTap: () => onTap(date),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              weekday,
              maxLines: 1,
              overflow: TextOverflow.fade,
              softWrap: false,
              style: context.texts.labelSmall?.copyWith(
                color: colors.textSecondary,
                fontWeight: FontWeight.w600,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 2),
            AnimatedDefaultTextStyle(
              duration: Motion.respect(context, Motion.fast),
              curve: Motion.easeOut,
              style:
                  context.texts.titleMedium?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: isSelected || isToday
                        ? FontWeight.w700
                        : FontWeight.w500,
                    fontSize: 15,
                  ) ??
                  const TextStyle(),
              child: Text(AppDate.date('d', language).format(date)),
            ),
          ],
        ),
      ),
    );
  }
}

class WeekMiniChevron extends StatelessWidget {
  const WeekMiniChevron({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppIconButton(
      icon: icon,
      tooltip: tooltip,
      onPressed: onPressed,
      size: 17,
    );
  }
}
