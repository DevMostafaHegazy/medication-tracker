import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/scheduler.dart' show Ticker;
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/sheet_progress.dart';
import 'clock_models.dart';
import 'clock_painter.dart';

/// The Today hero: a large analog clock above the next-dose copy.
///
/// The clock owns a single ticker. Sheet progress and the copy live outside
/// the [RepaintBoundary], so only the face repaints every frame.
class ClockHero extends StatefulWidget {
  const ClockHero({
    super.key,
    required this.child,
    required this.doses,
    required this.nextDoseKey,
    required this.selectedDay,
    this.clock,
    this.flashBusy = false,
  });

  /// Countdown, medication line, action and all-done/empty content.
  final Widget child;
  final List<ClockDose> doses;
  final String? nextDoseKey;

  /// True only while the hero's own Taken button is being processed.
  final bool flashBusy;
  final DateTime selectedDay;

  /// Source of wall-clock time. Production leaves this null and follows the
  /// system clock; the screenshot harness injects a fixed clock.
  final DateTime Function()? clock;

  /// Height of the hero area above the collapsed sheet.
  static double heroHeight(Size screen, double topInset) {
    return (screen.height * GlassTokens.sheetCollapsedFraction -
            topInset -
            AppSpacing.md -
            AppSpacing.sm)
        .clamp(120.0, 640.0);
  }

  @override
  State<ClockHero> createState() => _ClockHeroState();
}

class _ClockHeroState extends State<ClockHero>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final ValueNotifier<int> _repaint = ValueNotifier<int>(0);
  final ClockFrame _frame = ClockFrame();

  Timer? _clockTimer;
  ClockDose? _flashingDose;
  Duration? _flashStart;
  bool _smooth = false;
  bool _reduced = false;
  bool _configured = false;
  bool _everSmooth = false;
  bool _entranceDone = true;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
    _frame.now = _now();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bool reduced = MediaQuery.disableAnimationsOf(context);
    final bool inSheet = SheetProgressScope.maybeOf(context) != null;
    _configureMotion(smooth: !reduced && inSheet, reduced: reduced);
  }

  void _configureMotion({required bool smooth, required bool reduced}) {
    if (_configured && smooth == _smooth && reduced == _reduced) return;
    _configured = true;
    _smooth = smooth;
    _reduced = reduced;

    if (smooth) {
      _clockTimer?.cancel();
      _clockTimer = null;
      if (!_everSmooth) {
        _everSmooth = true;
        _entranceDone = false;
        _frame.entrance = 0;
      } else {
        _entranceDone = true;
        _frame.entrance = 1;
      }
      if (!_ticker.isActive) _ticker.start();
      return;
    }

    if (_ticker.isActive) _ticker.stop();
    _entranceDone = true;
    _frame.entrance = 1;
    if (reduced) {
      _frame.now = _wholeSecond(_now());
      _clockTimer ??= Timer.periodic(
        const Duration(seconds: 1),
        _onReducedTick,
      );
    } else {
      _clockTimer?.cancel();
      _clockTimer = null;
      _frame.now = _now();
    }
    _repaint.value++;
  }

  void _onTick(Duration elapsed) {
    _frame.elapsed = elapsed;
    _frame.now = _now();
    if (!_entranceDone) {
      final double progress = (elapsed.inMicroseconds / 900000).clamp(0.0, 1.0);
      _frame.entrance = progress;
      if (progress >= 1) _entranceDone = true;
    }
    _repaint.value++;
  }

  void _onReducedTick(Timer timer) {
    if (!mounted) return;
    _frame.now = _wholeSecond(_now());
    _repaint.value++;
  }

  DateTime _now() => (widget.clock ?? DateTime.now)();

  DateTime _wholeSecond(DateTime value) {
    return DateTime(
      value.year,
      value.month,
      value.day,
      value.hour,
      value.minute,
      value.second,
    );
  }

  @override
  void didUpdateWidget(covariant ClockHero oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.flashBusy && !oldWidget.flashBusy && _smooth && !_reduced) {
      final ClockDose? next = _findDose(widget.nextDoseKey, widget.doses);
      if (next != null) {
        _flashingDose = next;
        _flashStart = _frame.elapsed;
      }
    }
  }

  ClockDose? _findDose(String? key, List<ClockDose> doses) {
    if (key == null) return null;
    for (final ClockDose dose in doses) {
      if (dose.identityKey == key) return dose;
    }
    return null;
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    _ticker.dispose();
    _repaint.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_smooth && !_reduced) {
      _frame.now = _now();
    }
    final AppColors colors = context.appColors;
    final bool isToday = _sameDay(widget.selectedDay, _frame.now);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double screenWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final double screenHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight
            : MediaQuery.sizeOf(context).height;
        final double topInset = MediaQuery.paddingOf(context).top;
        final double height = ClockHero.heroHeight(
          Size(screenWidth, screenHeight),
          topInset,
        );
        final double diameter = math.max(
          1,
          math.min(screenWidth - 40, height * 0.62),
        );
        final double contentWidth = math.max(
          1,
          math.min(screenWidth - 40, 520),
        );

        return Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              top: topInset + AppSpacing.md,
              start: AppSpacing.screen,
              end: AppSpacing.screen,
            ),
            child: SizedBox(
              width: double.infinity,
              height: height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox.square(
                    key: const ValueKey<String>('clock-face'),
                    dimension: diameter,
                    child: RepaintBoundary(
                      child: CustomPaint(
                        painter: ClockPainter(
                          repaint: _repaint,
                          frame: _frame,
                          doses: widget.doses,
                          nextDoseKey: widget.nextDoseKey,
                          isToday: isToday,
                          heroColor: colors.hero,
                          reduceMotion: _reduced,
                          flashDose: _flashingDose,
                          flashStart: _flashStart,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.center,
                      child: SizedBox(width: contentWidth, child: widget.child),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
