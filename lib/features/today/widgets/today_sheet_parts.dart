import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/sheet_progress.dart';
import '../../../domain/entities/visit.dart';

/// Tiny per-row spread while the sheet opens.
class SheetSpreadRow extends StatelessWidget {
  const SheetSpreadRow({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (GlassConfig.isLite) return child;
    return SheetProgressBuilder(
      builder: (BuildContext context, double progress, Widget? child) {
        return Transform.translate(
          offset: Offset(0, progress * index * Motion.rowSpread),
          child: child,
        );
      },
      child: child,
    );
  }
}

class NextVisitRow extends StatelessWidget {
  const NextVisitRow({super.key, required this.visit});

  final Visit visit;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final String language = Localizations.localeOf(context).languageCode;
    final String date = AppDate.date(
      'yMMMMd',
      language,
    ).format(visit.nextVisitDate!);
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      child: Row(
        children: <Widget>[
          LightGlass(
            width: 38,
            height: 38,
            borderRadius: AppShapes.smallRadius,
            tint: colors.sectionMidday,
            tintStrength: 0.18,
            child: Center(
              child: Icon(
                CupertinoIcons.calendar,
                size: 18,
                color: colors.sectionMidday,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  context.l10n.nextVisitLabel,
                  style: context.texts.labelSmall?.copyWith(
                    color: colors.sectionMidday,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(date, style: context.texts.titleSmall),
                if (visit.reason.trim().isNotEmpty)
                  Text(
                    visit.reason,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.texts.bodySmall,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TodayLoadingRows extends StatelessWidget {
  const TodayLoadingRows({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        for (int index = 0; index < 3; index++) ...<Widget>[
          if (index > 0) const SizedBox(height: AppSpacing.sm),
          LightGlass(
            borderRadius: AppShapes.cardRadius,
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: SizedBox(
              height: 40,
              child: Row(
                children: <Widget>[
                  Container(
                    width: 27,
                    height: 27,
                    decoration: BoxDecoration(
                      color: context.appColors.glassFill,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Container(
                      height: 12,
                      decoration: ShapeDecoration(
                        color: context.appColors.skeleton,
                        shape: AppShapes.pill,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
