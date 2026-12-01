import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../utils/today_hero.dart';
import 'hero_typography.dart';

/// Huge minutes value, or hours + minutes when the next dose is further away.
class HeroCountdown extends StatelessWidget {
  const HeroCountdown({
    super.key,
    required this.countdown,
    required this.isArabic,
  });

  final DoseCountdown countdown;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final AppLocalizations l10n = context.l10n;
    final bool doublePart = countdown.hasHours;
    final double size = doublePart ? 66 : 92;
    final Color unitColor = colors.onHero.withValues(alpha: 0.75);
    final Widget minutes = _AnimatedNumber(
      value: countdown.minutes,
      style: heroNumberStyle(context, colors, size, isArabic),
    );
    final Widget minuteUnit = Padding(
      padding: const EdgeInsets.only(left: 5, bottom: 8),
      child: Text(
        l10n.minutesShort,
        textAlign: TextAlign.center,
        style: context.texts.titleSmall?.copyWith(
          color: unitColor,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
    final Widget value = doublePart
        ? Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: <Widget>[
              _AnimatedNumber(
                value: countdown.hours,
                style: heroNumberStyle(context, colors, size, isArabic),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 8),
                child: Text(
                  l10n.hoursShort,
                  textAlign: TextAlign.center,
                  style: context.texts.titleSmall?.copyWith(
                    color: unitColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              if (countdown.minutes > 0) ...<Widget>[
                const SizedBox(width: 8),
                minutes,
                minuteUnit,
              ],
            ],
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: TextDirection.ltr,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: <Widget>[minutes, minuteUnit],
          );
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.center,
      child: value,
    );
  }
}

/// A digit group that slides and fades only when its value changes.
class _AnimatedNumber extends StatelessWidget {
  const _AnimatedNumber({required this.value, required this.style});

  final int value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final Widget text = RepaintBoundary(
      key: ValueKey<int>(value),
      child: Text(
        '$value',
        maxLines: 1,
        textAlign: TextAlign.center,
        style: style,
      ),
    );
    return AnimatedSwitcher(
      duration: Motion.respect(context, Motion.fast),
      switchInCurve: Motion.easeOut,
      switchOutCurve: Motion.easeIn,
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.16),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
      child: text,
    );
  }
}
