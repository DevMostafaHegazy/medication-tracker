import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../domain/usecases/adherence_calculator.dart';
import '../providers/history_providers.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/theme/app_shapes.dart';

/// Calendar grid and legend for one month of dose history.
class HistoryCalendar extends StatelessWidget {
  const HistoryCalendar({super.key, required this.history});

  final MonthHistory history;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _CalendarCard(history: history),
        const SizedBox(height: AppSpacing.xl),
        const _Legend(),
      ],
    );
  }
}

class _CalendarCard extends ConsumerWidget {
  const _CalendarCard({required this.history});

  final MonthHistory history;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final String locale = Localizations.localeOf(context).languageCode;
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final DateTime month = history.month;
    final int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final int leading = DateTime(month.year, month.month).weekday - 1;
    final Map<int, DayHistory> byDay = <int, DayHistory>{
      for (final DayHistory day in history.days) day.date.day: day,
    };
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              AppIconButton(
                icon: rtl
                    ? CupertinoIcons.chevron_forward
                    : CupertinoIcons.chevron_back,
                tooltip: l10n.previousMonth,
                onPressed: () =>
                    ref.read(selectedMonthProvider.notifier).move(-1),
              ),
              Expanded(
                child: Text(
                  AppDate.date('yMMMM', locale).format(month),
                  textAlign: TextAlign.center,
                  style: context.texts.titleMedium,
                ),
              ),
              AppIconButton(
                icon: rtl
                    ? CupertinoIcons.chevron_back
                    : CupertinoIcons.chevron_forward,
                tooltip: l10n.nextMonth,
                onPressed: () =>
                    ref.read(selectedMonthProvider.notifier).move(1),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: <Widget>[
              for (int day = 1; day <= 7; day++)
                Expanded(
                  child: Center(
                    child: Text(
                      _weekday(l10n, day),
                      style: context.texts.labelSmall,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          AnimatedSize(
            duration: Motion.respect(context, Motion.medium),
            curve: Motion.easeOut,
            alignment: AlignmentDirectional.topStart,
            child: AnimatedSwitcher(
              duration: Motion.respect(context, Motion.fast),
              switchInCurve: Motion.easeOut,
              switchOutCurve: Motion.easeIn,
              child: GridView.builder(
                key: ValueKey<String>('${month.year}-${month.month}'),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: AppSpacing.xs,
                  crossAxisSpacing: AppSpacing.xs,
                ),
                itemCount: leading + daysInMonth,
                itemBuilder: (BuildContext context, int index) {
                  if (index < leading) return const SizedBox.shrink();
                  final int day = index - leading + 1;
                  final DateTime date = DateTime(month.year, month.month, day);
                  final DayHistory? entry = byDay[day];
                  return _CalendarDay(
                    date: date,
                    status: entry?.status ?? DayHistoryStatus.none,
                    locale: locale,
                    onTap: () => context.push(
                      '/history/${date.year}-${_two(date.month)}-${_two(date.day)}',
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _two(int value) => value.toString().padLeft(2, '0');

  static String _weekday(AppLocalizations l10n, int day) {
    return switch (day) {
      1 => l10n.mondayShort,
      2 => l10n.tuesdayShort,
      3 => l10n.wednesdayShort,
      4 => l10n.thursdayShort,
      5 => l10n.fridayShort,
      6 => l10n.saturdayShort,
      _ => l10n.sundayShort,
    };
  }
}

class _CalendarDay extends StatelessWidget {
  const _CalendarDay({
    required this.date,
    required this.status,
    required this.locale,
    required this.onTap,
  });

  final DateTime date;
  final DayHistoryStatus status;
  final String locale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final DateTime now = DateTime.now();
    final bool today =
        date.year == now.year && date.month == now.month && date.day == now.day;
    final String value = AppDate.date('d', locale).format(date);
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final TextStyle? textStyle = context.texts.labelMedium?.copyWith(
      color: status == DayHistoryStatus.taken
          ? (dark ? colors.onTaken : colors.textPrimary)
          : status == DayHistoryStatus.skipped
          ? colors.textSecondary
          : colors.textPrimary,
      fontWeight: today || status != DayHistoryStatus.none
          ? FontWeight.w700
          : FontWeight.w500,
    );
    Widget cell;
    if (status == DayHistoryStatus.none) {
      cell = Center(child: Text(value, style: textStyle));
    } else {
      final Color fill = switch (status) {
        DayHistoryStatus.taken => colors.taken.withValues(alpha: 0.62),
        DayHistoryStatus.missed => colors.glassFillStrong,
        DayHistoryStatus.skipped => colors.glassFill.withValues(alpha: 0.5),
        _ => colors.glassFill,
      };
      cell = LightGlass(
        borderRadius: const BorderRadius.all(Radius.circular(AppRadii.sm)),
        fill: fill,
        borderStart: today
            ? colors.primary
            : status == DayHistoryStatus.missed
            ? Colors.white.withValues(alpha: 0.62)
            : colors.glassBorderStart,
        borderEnd: colors.glassBorderEnd,
        child: Center(child: Text(value, style: textStyle)),
      );
    }
    return PressScale(
      scale: 0.9,
      hapticType: HapticType.select,
      onTap: onTap,
      child: Semantics(
        button: true,
        label: AppDate.date('yMMMMd', locale).format(date),
        child: AnimatedSize(
          duration: Motion.respect(context, Motion.fast),
          curve: Motion.easeOut,
          child: SizedBox.expand(child: cell),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColors colors = context.appColors;
    final List<(Color, String)> items = <(Color, String)>[
      (colors.taken, l10n.calendarTaken),
      (colors.late, l10n.calendarMissed),
      (colors.skipped, l10n.calendarSkipped),
      (colors.upcoming, l10n.calendarFuture),
    ];
    return Wrap(
      spacing: AppSpacing.lg,
      runSpacing: AppSpacing.sm,
      children: <Widget>[
        for (final (Color color, String label) in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              LightGlass(
                width: 11,
                height: 11,
                borderRadius: const BorderRadius.all(Radius.circular(3)),
                fill: color.withValues(alpha: 0.65),
                child: const SizedBox.shrink(),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(label, style: context.texts.labelSmall),
            ],
          ),
      ],
    );
  }
}
