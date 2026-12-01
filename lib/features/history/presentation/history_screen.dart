import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/animated_hero_number.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/glass_sheet_scaffold.dart';
import '../../../core/widgets/hero_backdrop.dart';
import '../../../core/widgets/sheet_progress.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../domain/usecases/adherence_calculator.dart';
import '../providers/history_providers.dart';
import 'history_calendar.dart';

/// Monthly history and adherence above a draggable glass sheet.
class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<MonthHistory> monthAsync = ref.watch(historyMonthProvider);
    final MonthHistory? history = monthAsync.value;
    final int? adherence = history?.adherence == null
        ? null
        : (history!.adherence! * 100).round();
    final String locale = Localizations.localeOf(context).languageCode;

    return GlassSheetScaffold(
      backdrop: const HeroBackdrop(heightFraction: 0.70),
      handleSemantics: l10n.sheetHandleSemantics,
      hero: _AdherenceHero(
        percentage: adherence,
        label: l10n.adherence,
        caption: history == null
            ? null
            : AppDate.date('yMMMM', locale).format(history.month),
      ),
      sheetHeader: Row(
        children: <Widget>[
          Expanded(
            child: Text(l10n.historyTitle, style: context.texts.headlineLarge),
          ),
          AppIconButton(
            icon: CupertinoIcons.search,
            tooltip: l10n.searchTooltip,
            glass: true,
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      sheetBody: monthAsync.hasValue
          ? _MonthContent(history: monthAsync.requireValue, onRetry: null)
          : monthAsync.hasError
          ? _ErrorBody(onRetry: () => ref.invalidate(historyMonthProvider))
          : const SkeletonList(itemCount: 2, cardHeight: 120),
    );
  }
}

class _AdherenceHero extends StatelessWidget {
  const _AdherenceHero({
    required this.percentage,
    required this.label,
    required this.caption,
  });

  final int? percentage;
  final String label;
  final String? caption;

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
          style: context.texts.labelMedium?.copyWith(
            color: colors.onHeroSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: AnimatedHeroNumber(
            value: percentage,
            suffix: percentage == null ? '' : '%',
            style: context.texts.displayLarge?.copyWith(
              color: colors.onHero,
              fontSize: 92,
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
            style: context.texts.bodyMedium?.copyWith(
              color: colors.onHeroSecondary,
            ),
          ),
        ],
      ],
    );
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
              child: Opacity(
                opacity: (1 - p * Motion.heroFadeRate).clamp(0.0, 1.0),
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

class _MonthContent extends ConsumerWidget {
  const _MonthContent({required this.history, this.onRetry});

  final MonthHistory history;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    if (history.days.isEmpty) {
      return EmptyState(
        title: l10n.noHistoryTitle,
        body: l10n.noHistoryBody,
        compact: true,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        LightGlass(
          borderRadius: AppShapes.cardRadius,
          padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(l10n.adherenceDescription, style: context.texts.bodySmall),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.doseSummary(
                  localizedCount(context, history.takenCount),
                  localizedCount(context, history.skippedCount),
                  localizedCount(context, history.missedCount),
                ),
                style: context.texts.labelSmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        HistoryCalendar(history: history),
      ],
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        EmptyState(
          title: context.l10n.errorGeneric,
          body: context.l10n.errorGeneric,
          actionLabel: context.l10n.retry,
          onAction: onRetry,
          compact: true,
        ),
      ],
    );
  }
}
