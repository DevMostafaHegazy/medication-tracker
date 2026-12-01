import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/utils/app_date_format.dart';
import 'week_strip_parts.dart';
import '../../../core/widgets/glass_container.dart';

/// Compact seven-day picker. It is light glass (no blur) so it can live inside
/// the scrolling sheet without spending a backdrop filter.
class WeekStrip extends StatefulWidget {
  const WeekStrip({
    super.key,
    required this.selectedDate,
    required this.onSelect,
    required this.onPreviousWeek,
    required this.onNextWeek,
    required this.today,
  });

  final DateTime selectedDate;
  final ValueChanged<DateTime> onSelect;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;
  final DateTime today;

  @override
  State<WeekStrip> createState() => _WeekStripState();
}

class _WeekStripState extends State<WeekStrip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pill = AnimationController.unbounded(
    vsync: this,
    value: _selectedIndex.toDouble(),
  );

  double _itemWidth = 0;
  bool _dragging = false;
  int _lastTick = -1;

  DateTime get _weekStart => widget.selectedDate.subtract(
    Duration(days: widget.selectedDate.weekday - DateTime.monday),
  );

  int get _selectedIndex => widget.selectedDate.weekday - DateTime.monday;

  @override
  void didUpdateWidget(covariant WeekStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    final int next = _selectedIndex;
    if (oldWidget.selectedDate != widget.selectedDate && !_dragging) {
      Motion.springTo(
        _pill,
        next.toDouble(),
        spring: Motion.snappy,
        reduceMotion: MediaQuery.disableAnimationsOf(context),
      );
    }
  }

  void _onDragStart(DragStartDetails details) {
    _dragging = true;
    _lastTick = _pill.value.round();
    _pill.stop();
  }

  void _onDragUpdate(DragUpdateDetails details, bool rtl) {
    if (_itemWidth <= 0) return;
    final double delta = details.primaryDelta ?? 0;
    final double direction = rtl ? -1 : 1;
    final double next = (_pill.value + direction * delta / _itemWidth).clamp(
      0.0,
      6.0,
    );
    _pill.value = next;
    final int tick = next.round();
    if (tick != _lastTick) {
      _lastTick = tick;
      Haptics.select();
    }
  }

  void _onDragEnd(DragEndDetails details, bool rtl) {
    _dragging = false;
    final double velocity = rtl
        ? -(details.velocity.pixelsPerSecond.dx)
        : details.velocity.pixelsPerSecond.dx;
    final double target = Motion.projectedIndex(
      position: _pill.value,
      velocity: velocity,
      itemExtent: _itemWidth,
      count: 7,
    );
    Motion.springTo(
      _pill,
      target,
      spring: Motion.snappy,
      reduceMotion: MediaQuery.disableAnimationsOf(context),
    );
    final int index = target.round();
    if (index != _selectedIndex) {
      Haptics.select();
      widget.onSelect(_weekStart.add(Duration(days: index)));
    }
  }

  @override
  void dispose() {
    _pill.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColors colors = context.appColors;
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final String language = Localizations.localeOf(context).languageCode;
    final DateTime weekStart = _weekStart;
    final String month = AppDate.date(
      'yMMMM',
      language,
    ).format(widget.selectedDate);

    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: AnimatedSwitcher(
                  duration: Motion.respect(context, Motion.fast),
                  switchInCurve: Motion.easeOut,
                  switchOutCurve: Motion.easeIn,
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                  child: Text(
                    month,
                    key: ValueKey<String>('$month-${widget.selectedDate.year}'),
                    style: context.texts.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              WeekMiniChevron(
                icon: rtl
                    ? CupertinoIcons.chevron_right
                    : CupertinoIcons.chevron_left,
                tooltip: l10n.previousWeek,
                onPressed: widget.onPreviousWeek,
              ),
              WeekMiniChevron(
                icon: rtl
                    ? CupertinoIcons.chevron_left
                    : CupertinoIcons.chevron_right,
                tooltip: l10n.nextWeek,
                onPressed: widget.onNextWeek,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxs),
          RepaintBoundary(
            child: SizedBox(
              height: 58,
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  _itemWidth = constraints.maxWidth / 7;
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onHorizontalDragStart: _onDragStart,
                    onHorizontalDragUpdate: (DragUpdateDetails details) =>
                        _onDragUpdate(details, rtl),
                    onHorizontalDragEnd: (DragEndDetails details) =>
                        _onDragEnd(details, rtl),
                    child: Stack(
                      children: <Widget>[
                        AnimatedBuilder(
                          animation: _pill,
                          builder: (BuildContext context, Widget? child) {
                            final double position = _pill.value.clamp(0.0, 6.0);
                            final double stretch = _dragging
                                ? 1.03
                                : Motion.stretchForVelocity(
                                    _pill.velocity,
                                    maxStretch: 0.06,
                                  );
                            final double x = rtl
                                ? constraints.maxWidth -
                                      _itemWidth * (position + 1)
                                : _itemWidth * position;
                            return Positioned(
                              left: x + AppSpacing.xxs,
                              top: AppSpacing.xxs,
                              bottom: AppSpacing.xxs,
                              width: _itemWidth - AppSpacing.xs,
                              child: Transform.scale(
                                scaleX: stretch,
                                child: const LightGlass(
                                  borderRadius: AppShapes.mediumRadius,
                                  selected: true,
                                  tint: AppPalette.heroRed,
                                  tintStrength: 0.20,
                                  child: SizedBox.expand(),
                                ),
                              ),
                            );
                          },
                        ),
                        Positioned.fill(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              for (int index = 0; index < 7; index++)
                                Expanded(
                                  child: WeekDayCell(
                                    date: weekStart.add(Duration(days: index)),
                                    isSelected: _selectedIndex == index,
                                    isToday: _sameDay(
                                      weekStart.add(Duration(days: index)),
                                      widget.today,
                                    ),
                                    weekday: _weekdayShort(
                                      l10n,
                                      weekStart
                                          .add(Duration(days: index))
                                          .weekday,
                                    ),
                                    language: language,
                                    onTap: widget.onSelect,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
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

  static bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static String _weekdayShort(AppLocalizations l10n, int weekday) {
    return switch (weekday) {
      DateTime.monday => l10n.mondayShort,
      DateTime.tuesday => l10n.tuesdayShort,
      DateTime.wednesday => l10n.wednesdayShort,
      DateTime.thursday => l10n.thursdayShort,
      DateTime.friday => l10n.fridayShort,
      DateTime.saturday => l10n.saturdayShort,
      _ => l10n.sundayShort,
    };
  }
}
