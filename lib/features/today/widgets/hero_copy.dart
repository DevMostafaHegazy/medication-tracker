import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/localized_values.dart';
import '../../../domain/entities/dose.dart';
import '../../medications/utils/schedule_summary.dart';
import '../utils/today_hero.dart';
import 'hero_countdown.dart';
import 'hero_taken_button.dart';
import 'hero_typography.dart';

/// Centered next-dose / done / no-doses copy below the analog clock.
class HeroCopy extends StatelessWidget {
  const HeroCopy({
    super.key,
    required this.model,
    required this.dayLabel,
    required this.busy,
    required this.onTaken,
    this.now,
    this.loading = false,
  });

  final TodayHeroModel? model;
  final String dayLabel;
  final DateTime? now;
  final bool busy;
  final VoidCallback onTaken;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final AppLocalizations l10n = context.l10n;
    final String language = Localizations.localeOf(context).languageCode;
    final bool isArabic = language == 'ar';
    final TodayHeroModel? hero = model;

    if (loading || hero == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            dayLabel,
            textAlign: TextAlign.center,
            style: heroLabelStyle(context, colors),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '—',
            textAlign: TextAlign.center,
            style: heroNumberStyle(context, colors, 92, isArabic),
          ),
        ],
      );
    }

    if (hero.kind == TodayHeroKind.noDoses) {
      return _simple(
        context,
        colors,
        label: dayLabel,
        headline: l10n.noDoses,
        size: 40,
        isArabic: isArabic,
      );
    }

    if (hero.kind == TodayHeroKind.done) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            dayLabel,
            textAlign: TextAlign.center,
            style: heroLabelStyle(context, colors),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.done,
            textAlign: TextAlign.center,
            style: heroNumberStyle(context, colors, 82, isArabic),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.takenCountOfTotal(
              localizedCount(context, hero.taken),
              localizedCount(context, hero.total),
            ),
            textAlign: TextAlign.center,
            style: context.texts.titleMedium?.copyWith(
              color: colors.onHeroSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    }

    final DoseEntry next = hero.next!;
    final DoseCountdown countdown = countdownFor(
      next.slot.scheduledAt,
      now ?? DateTime.now(),
    );
    final String dose = isolateLtr(
      '${formatDose(next.slot.dose)} ${next.slot.unit}',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AnimatedSwitcher(
          duration: Motion.respect(context, Motion.theme),
          switchInCurve: Motion.easeOut,
          switchOutCurve: Motion.easeIn,
          child: Column(
            key: ValueKey<String>(next.slot.identityKey),
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.22,
                child: HeroCountdown(countdown: countdown, isArabic: isArabic),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text.rich(
                TextSpan(
                  children: <InlineSpan>[
                    TextSpan(text: next.slot.medication.name),
                    const TextSpan(text: ' · '),
                    TextSpan(
                      text: dose,
                      style: const TextStyle(
                        fontFeatures: <FontFeature>[
                          FontFeature.tabularFigures(),
                        ],
                      ),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: context.texts.bodyLarge?.copyWith(
                  color: colors.onHero,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        HeroTakenButton(busy: busy, onTap: onTaken, label: l10n.taken),
      ],
    );
  }

  Widget _simple(
    BuildContext context,
    AppColors colors, {
    required String label,
    required String headline,
    required double size,
    required bool isArabic,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          textAlign: TextAlign.center,
          style: heroLabelStyle(context, colors),
        ),
        const SizedBox(height: AppSpacing.xs),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.center,
          child: Text(
            headline,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: heroNumberStyle(context, colors, size, isArabic),
          ),
        ),
      ],
    );
  }
}
