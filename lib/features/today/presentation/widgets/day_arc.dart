import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/route_observer.dart';
import '../../../../core/theme/motion.dart';
import '../../../../core/utils/app_date_format.dart';
import '../../../../core/utils/localized_values.dart';
import '../../../../core/widgets/glass_config.dart';
import 'day_arc_chip_controller.dart';
import 'day_arc_math.dart';
import 'day_arc_painter.dart';
import 'day_arc_parts.dart';
import 'day_arc_runtime.dart';
import 'day_arc_view.dart';

/// A live day dome over the Today hero.
///
/// The static layer (track, past portion, dose marks) is a RepaintBoundary
/// CustomPainter. Only the orb and a one-shot mark pop use animation.
class DayArc extends StatefulWidget {
  const DayArc({
    super.key,
    required this.doses,
    required this.selectedDay,
    this.height = 96,
    this.now,
    this.onDoseTap,
    this.center,
  });

  final List<DayArcDose> doses;
  final DateTime selectedDay;
  final double height;

  /// Fixed clock for tests. Production leaves this null and follows the real
  /// minute-aligned timer.
  final DateTime? now;
  final ValueChanged<DayArcDose>? onDoseTap;
  final Widget? center;

  @override
  State<DayArc> createState() => _DayArcState();
}

class _DayArcState extends State<DayArc>
    with TickerProviderStateMixin, WidgetsBindingObserver, RouteAware {
  late DateTime _now = widget.now ?? DateTime.now();
  late final AnimationController _reveal = AnimationController(
    vsync: this,
    duration: Duration(
      milliseconds:
          Motion.dayArcMarkReveal.inMilliseconds +
          Motion.dayArcMarkStagger.inMilliseconds *
              math.max(0, widget.doses.length - 1),
    ),
  );
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: Motion.fast,
  );
  late final Animation<double> _popCurve = CurvedAnimation(
    parent: _pop,
    curve: Motion.dialogCurve,
  );
  late final AnimationController _orb = AnimationController.unbounded(
    vsync: this,
    value: DayArcMath.fractionForTime(widget.now ?? DateTime.now()),
  );
  late final DayArcClock _clock = DayArcClock(
    enabled: widget.now == null,
    onTick: _onClockTick,
  );
  late final DayArcStateTracker _stateTracker = DayArcStateTracker(
    widget.doses,
  );
  final DayArcChipController _chip = DayArcChipController();
  DayArcGeometry? _geometry;
  Set<String> _popping = const <String>{};
  bool _reduce = false;
  bool _startedReveal = false;
  ModalRoute<dynamic>? _route;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _clock.start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduce = MediaQuery.disableAnimationsOf(context);
    if (!_startedReveal) {
      _startedReveal = true;
      if (_reduce || !GlassPerformanceMonitor.optionalAnimations.value) {
        _reveal.value = 1;
      } else {
        _reveal.forward();
      }
    }
    if (_reduce) _orb.value = DayArcMath.fractionForTime(_now);
    final ModalRoute<dynamic>? route = ModalRoute.of(context);
    if (route != _route) {
      if (_route != null) appRouteObserver.unsubscribe(this);
      _route = route;
      if (route != null) appRouteObserver.subscribe(this, route);
    }
  }

  @override
  void didUpdateWidget(covariant DayArc oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.doses.isEmpty &&
        widget.doses.isNotEmpty &&
        _reveal.isCompleted &&
        !_reduce) {
      _reveal
        ..duration = Duration(
          milliseconds:
              Motion.dayArcMarkReveal.inMilliseconds +
              Motion.dayArcMarkStagger.inMilliseconds *
                  math.max(0, widget.doses.length - 1),
        )
        ..forward(from: 0);
    }
    if (oldWidget.now != widget.now && widget.now != null) {
      _now = widget.now!;
      _syncOrb(immediate: true);
    }
    if (!DayArcMath.isToday(oldWidget.selectedDay, _now) &&
        DayArcMath.isToday(widget.selectedDay, _now)) {
      _syncOrb(immediate: true);
    }
    if (oldWidget.selectedDay != widget.selectedDay) {
      _now = widget.now ?? DateTime.now();
      _syncOrb(immediate: true);
    }
    final Set<String> changed = _stateTracker.update(widget.doses);
    if (changed.isEmpty || _reduce) return;
    _popping = changed;
    _pop.forward(from: 0);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _clock.resume();
  }

  @override
  void didPushNext() => _chip.dismiss();

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (_route != null) appRouteObserver.unsubscribe(this);
    _clock.dispose();
    _chip.dispose();
    _reveal.dispose();
    _pop.dispose();
    _orb.dispose();
    super.dispose();
  }

  void _onClockTick() {
    if (!mounted) return;
    setState(() => _now = DateTime.now());
    _syncOrb();
  }

  void _syncOrb({bool immediate = false}) {
    final double target = DayArcMath.fractionForTime(_now);
    if (immediate ||
        _reduce ||
        !GlassPerformanceMonitor.optionalAnimations.value) {
      _orb.value = target;
      return;
    }
    Motion.springTo(_orb, target, spring: Motion.smooth);
  }

  Offset _pointFor(DayArcMark mark, DayArcGeometry geometry, bool rtl) {
    return geometry.pointAt(mark.fraction, rtl) +
        geometry.normalAt(mark.fraction, rtl) * mark.radialOffset;
  }

  void _onTapUp(
    Offset position,
    DayArcGeometry geometry,
    List<DayArcMark> marks,
    bool rtl,
  ) {
    DayArcMark? nearest;
    double best = 22;
    Offset? point;
    for (final DayArcMark mark in marks) {
      final Offset candidate = _pointFor(mark, geometry, rtl);
      final double distance = (candidate - position).distance;
      if (distance <= best) {
        best = distance;
        nearest = mark;
        point = candidate;
      }
    }
    if (nearest == null || point == null) return;
    _chip.show(nearest.dose, point);
    widget.onDoseTap?.call(nearest.dose);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final String language = Localizations.localeOf(context).languageCode;
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final int taken = widget.doses
        .where((DayArcDose dose) => dose.state == DayArcMarkState.taken)
        .length;
    final String time = AppDate.pattern('HH:mm', language).format(_now);
    final String semantics = l10n.dayArcSemantics(
      time,
      localizedCount(context, widget.doses.length),
      localizedCount(context, taken),
    );
    return Semantics(
      container: true,
      label: semantics,
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final Size size = constraints.biggest;
            if (_geometry == null || _geometry!.size != size) {
              _geometry = DayArcGeometry.forSize(size);
            }
            final DayArcGeometry geometry = _geometry!;
            final List<DayArcMark> marks = DayArcMath.marksFor(widget.doses);
            final bool isToday = DayArcMath.isToday(widget.selectedDay, _now);
            final double past = DayArcMath.pastFraction(
              selectedDay: widget.selectedDay,
              now: _now,
            );
            final double revealMs = _reduce || _reveal.value >= 0.999
                ? 1e9
                : _reveal.value * _reveal.duration!.inMilliseconds;
            final Widget staticLayer = RepaintBoundary(
              child: AnimatedBuilder(
                animation: Listenable.merge(<Listenable>[_reveal, _pop]),
                builder: (BuildContext context, Widget? child) {
                  return CustomPaint(
                    painter: DayArcPainter(
                      geometry: geometry,
                      marks: marks,
                      pastFraction: past,
                      rtl: rtl,
                      revealElapsedMs: revealMs,
                      pop: _popCurve.value,
                      popping: _popping,
                    ),
                  );
                },
              ),
            );
            return ValueListenableBuilder<DayArcChipState?>(
              valueListenable: _chip.value,
              builder: (BuildContext context, DayArcChipState? chipState, _) {
                final Widget? chip = chipState == null
                    ? null
                    : DayArcChipAt(
                        label: l10n.dayArcDoseChip(
                          chipState.dose.medicationName,
                          AppDate.pattern(
                            'HH:mm',
                            language,
                          ).format(chipState.dose.scheduledAt),
                        ),
                        point: chipState.point,
                        canvasSize: size,
                      );
                return DayArcView(
                  staticLayer: staticLayer,
                  geometry: geometry,
                  orb: _orb,
                  rtl: rtl,
                  showOrb: isToday,
                  center: widget.center,
                  chip: chip,
                  onTap: (Offset position) =>
                      _onTapUp(position, geometry, marks, rtl),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
