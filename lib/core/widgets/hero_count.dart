import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../theme/motion.dart';
import 'sheet_progress.dart';

/// The shared red-hero statement used by Medications, Records, and History.
/// One huge number (or short word) plus a small label. It follows sheet
/// progress with the same parallax as Today without rebuilding the copy.
class HeroCountContent extends StatelessWidget {
  const HeroCountContent({
    super.key,
    required this.label,
    required this.value,
    this.caption,
    this.numberSize = 92,
    this.footer,
  });

  final String label;
  final String value;
  final String? caption;
  final double numberSize;

  /// Optional content under the number, used by the Medications strip.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.paddingOf(context).top;
    final AppColors colors = context.appColors;
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final Widget copy = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.texts.labelMedium?.copyWith(
            color: colors.onHeroSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            value,
            maxLines: 1,
            style: context.texts.displayLarge?.copyWith(
              color: colors.onHero,
              fontSize: numberSize,
              height: 0.98,
              fontWeight: FontWeight.w500,
              letterSpacing: isArabic ? 0 : -4.2,
            ),
          ),
        ),
        if (caption != null) ...<Widget>[
          const SizedBox(height: AppSpacing.sm),
          Text(
            caption!,
            maxLines: 2,
            style: context.texts.bodyMedium?.copyWith(
              color: colors.onHeroSecondary,
            ),
          ),
        ],
        if (footer != null) ...<Widget>[
          const SizedBox(height: AppSpacing.md),
          footer!,
        ],
      ],
    );
    final SheetProgressScope? scope = SheetProgressScope.maybeOf(context);
    final Animation<double> fade = scope == null
        ? const AlwaysStoppedAnimation<double>(1)
        : Tween<double>(begin: 1, end: 0).animate(scope.animation);
    return SheetProgressBuilder(
      child: copy,
      builder: (BuildContext context, double progress, Widget? child) {
        final double p = progress.clamp(0.0, 1.0);
        return Align(
          alignment: AlignmentDirectional.topStart,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              AppSpacing.xl,
              topInset + AppSpacing.xl,
              AppSpacing.xl,
              0,
            ),
            child: IgnorePointer(
              ignoring: p > 0.55,
              child: FadeTransition(
                opacity: fade,
                child: Transform.translate(
                  offset: Offset(0, -p * Motion.heroParallaxY),
                  child: Transform.scale(
                    scale: 1 - p * Motion.heroScaleReduction,
                    alignment: AlignmentDirectional.topStart,
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
