import 'dart:async';

import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../layout/app_layout.dart';
import '../settings/app_settings.dart';
import '../theme/app_tokens.dart';
import '../theme/motion.dart';
import 'glass_container.dart';
import 'press_scale.dart';
import 'sheet_progress.dart';

/// A hero backdrop with a draggable liquid-glass sheet.
///
/// The sheet is laid out once at the expanded height and only translated; no
/// glass is rebuilt while the finger moves. Hero content can follow the same
/// progress through [SheetProgressBuilder].
class GlassSheetScaffold extends StatefulWidget {
  const GlassSheetScaffold({
    super.key,
    required this.backdrop,
    required this.hero,
    required this.sheetHeader,
    required this.sheetBody,
    this.collapsedFraction = GlassTokens.sheetCollapsedFraction,
    this.expandedFraction = GlassTokens.sheetExpandedFraction,
    this.semanticLabel,
    this.handleSemantics,
    this.showEntranceHint = false,
  });

  final Widget backdrop;
  final Widget hero;
  final Widget sheetHeader;
  final Widget sheetBody;
  final double collapsedFraction;
  final double expandedFraction;
  final String? semanticLabel;
  final String? handleSemantics;

  /// A single ~24 px peek after the first-ever entrance. Persisted so it never
  /// repeats. Today passes true; other screens leave it false.
  final bool showEntranceHint;

  @override
  State<GlassSheetScaffold> createState() => _GlassSheetScaffoldState();
}

class _GlassSheetScaffoldState extends State<GlassSheetScaffold>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: 0,
  );
  late final SheetProgressHub _localHub = SheetProgressHub();
  SheetProgressHub? _hub;
  bool _entranceStarted = false;

  double _travel = 1;
  bool _dragging = false;
  double _dragStartP = 0;
  double _dragTotalDy = 0;
  double _filteredVelocity = 0;
  Duration? _lastDragTimestamp;
  bool _scrollEnabled = false;
  bool _overscrollDragging = false;
  double _overscrollStartP = 1;
  double _overscrollAccum = 0;
  bool _hintScheduled = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_publish);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final SheetProgressHub? next = SheetHubScope.maybeOf(context);
    if (next != _hub) {
      _hub?.reset();
      _hub = next;
    }
    if (TickerMode.valuesOf(context).enabled) {
      _publish();
    }
    if (!_entranceStarted) {
      _entranceStarted = true;
      final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
      if (reduceMotion) {
        _controller.value = 0;
      } else {
        _controller.value = -0.18;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          Motion.springTo(
            _controller,
            0,
            spring: GlassConfig.isLite ? Motion.snappy : Motion.sheet,
            reduceMotion: MediaQuery.disableAnimationsOf(context),
          );
        });
      }
    }
    if (widget.showEntranceHint && !_hintScheduled) {
      _hintScheduled = true;
      unawaited(_playOneTimeHint());
    }
  }

  Future<void> _playOneTimeHint() async {
    if (MediaQuery.disableAnimationsOf(context)) return;
    if (!GlassPerformanceMonitor.optionalAnimations.value) return;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(PrefsKeys.sheetHintShown) ?? false) return;
    await prefs.setBool(PrefsKeys.sheetHintShown, true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted || _dragging) return;
    await _controller.animateWith(
      SpringSimulation(Motion.sheet, _controller.value, 24 / _travel, 0),
    );
    if (!mounted || _dragging) return;
    await _controller.animateWith(
      SpringSimulation(Motion.sheet, _controller.value, 0, 0),
    );
  }

  void _publish() {
    final double p = _controller.value;
    (_hub ?? _localHub).publish(
      p,
      _dragging ? _filteredVelocity : _controller.velocity,
    );
    final bool expanded = p >= 0.995;
    if (!_overscrollDragging && expanded != _scrollEnabled) {
      _scrollEnabled = expanded;
      if (mounted) setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_publish);
    _controller.dispose();
    _localHub.dispose();
    _hub?.reset();
    super.dispose();
  }

  double _rubber(double raw) {
    if (raw >= 0 && raw <= 1) return raw;
    final double over = raw > 1 ? (raw - 1) * _travel : (-raw) * _travel;
    final double resisted = Motion.rubberBand(
      over,
      GlassTokens.sheetShadowBlur * 5,
    );
    return raw > 1 ? 1 + resisted / _travel : -resisted / _travel;
  }

  void _onDragStart(DragStartDetails details) {
    _controller.stop();
    _dragging = true;
    _dragStartP = _controller.value;
    _dragTotalDy = 0;
    _filteredVelocity = 0;
    _lastDragTimestamp = details.sourceTimeStamp;
  }

  void _onDragUpdate(DragUpdateDetails details) {
    _dragTotalDy += details.primaryDelta ?? 0;
    final double raw = _dragStartP - _dragTotalDy / _travel;
    final Duration? stamp = details.sourceTimeStamp;
    if (stamp != null && _lastDragTimestamp != null) {
      final double dt =
          (stamp - _lastDragTimestamp!).inMicroseconds / 1000000.0;
      if (dt > 0) {
        final double instant = -(details.primaryDelta ?? 0) / _travel / dt;
        _filteredVelocity = _filteredVelocity * 0.78 + instant * 0.22;
      }
    }
    _lastDragTimestamp = stamp;
    _controller.value = _rubber(raw);
  }

  void _onDragEnd(DragEndDetails details) {
    _dragging = false;
    final double release = Motion.sheetVelocity(
      details.velocity.pixelsPerSecond.dy,
      _travel,
    );
    final double velocity = release * 0.35 + _filteredVelocity * 0.65;
    final double position = _controller.value.clamp(-0.2, 1.2);
    final double target = Motion.snapSheetDetent(
      position: position,
      velocity: velocity,
    );
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = target;
      return;
    }
    _controller.animateWith(
      SpringSimulation(Motion.sheet, position, target, velocity),
    );
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification is OverscrollNotification &&
        notification.overscroll < 0 &&
        _controller.value >= 0.98) {
      if (!_overscrollDragging) {
        _controller.stop();
        _overscrollDragging = true;
        _overscrollStartP = _controller.value;
        _overscrollAccum = 0;
      }
      _overscrollAccum += -notification.overscroll;
      _controller.value = (_overscrollStartP - _overscrollAccum / _travel)
          .clamp(0.0, 1.0);
      return false;
    }
    if (notification is ScrollEndNotification && _overscrollDragging) {
      _overscrollDragging = false;
      _overscrollAccum = 0;
      final double position = _controller.value.clamp(0.0, 1.0);
      final double target = position < 0.5 ? 0 : 1;
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = target;
      } else {
        _controller.animateWith(
          SpringSimulation(Motion.sheet, position, target, 0),
        );
      }
      return false;
    }
    return false;
  }

  void _toggleDetent() {
    final double target = _controller.value < 0.5 ? 1 : 0;
    Motion.springTo(
      _controller,
      target,
      spring: Motion.sheet,
      reduceMotion: MediaQuery.disableAnimationsOf(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double height = constraints.maxHeight;
        final double expandedTop = height * widget.expandedFraction;
        final double collapsedTop = height * widget.collapsedFraction;
        _travel = (collapsedTop - expandedTop).clamp(1.0, double.infinity);
        final double sheetHeight = height - expandedTop;
        final double distance = collapsedTop - expandedTop;
        final double keyboard = MediaQuery.viewInsetsOf(context).bottom;
        final double bottomGuard = keyboard > 0
            ? keyboard + AppLayout.tabBarBreathingRoom
            : AppLayout.clearanceOf(context);

        final Widget scrollView = NotificationListener<ScrollNotification>(
          onNotification: _onScrollNotification,
          child: SingleChildScrollView(
            physics: _scrollEnabled
                ? const ClampingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  )
                : const NeverScrollableScrollPhysics(),
            padding: EdgeInsetsDirectional.fromSTEB(
              AppSpacing.screen,
              0,
              AppSpacing.screen,
              bottomGuard,
            ),
            child: widget.sheetBody,
          ),
        );

        final Widget sheetContent = Column(
          children: <Widget>[
            _DragHandle(
              onTap: _toggleDetent,
              semanticLabel: widget.handleSemantics,
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.screen,
                0,
                AppSpacing.screen,
                AppSpacing.md,
              ),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onVerticalDragStart: _onDragStart,
                onVerticalDragUpdate: _onDragUpdate,
                onVerticalDragEnd: _onDragEnd,
                child: widget.sheetHeader,
              ),
            ),
            Expanded(
              child: _scrollEnabled
                  ? scrollView
                  : Padding(
                      padding: EdgeInsets.only(bottom: bottomGuard),
                      // Hard-edge clip at the tab bar clearance line. The sheet
                      // glass continues underneath, but no row is readable
                      // there while collapsed.
                      child: ClipRect(
                        clipBehavior: Clip.hardEdge,
                        child: scrollView,
                      ),
                    ),
            ),
          ],
        );
        final Widget sheet = GestureDetector(
          behavior: HitTestBehavior.translucent,
          onVerticalDragStart: _scrollEnabled ? null : _onDragStart,
          onVerticalDragUpdate: _scrollEnabled ? null : _onDragUpdate,
          onVerticalDragEnd: _scrollEnabled ? null : _onDragEnd,
          child: RepaintBoundary(
            child: GlassContainer(
              borderRadius: const BorderRadius.all(
                Radius.circular(AppRadii.sheet),
              ),
              useBlur: true,
              padding: EdgeInsets.zero,
              shadows: const <BoxShadow>[
                BoxShadow(
                  color: Color(0x40000000),
                  blurRadius: GlassTokens.sheetShadowBlur,
                  offset: Offset(0, GlassTokens.sheetShadowOffsetY),
                ),
              ],
              child: sheetContent,
            ),
          ),
        );

        final Widget positionedSheet = Positioned(
          top: expandedTop,
          left: 0,
          right: 0,
          height: sheetHeight,
          child: AnimatedBuilder(
            animation: _controller,
            child: sheet,
            builder: (BuildContext context, Widget? child) {
              final double p = _controller.value;
              final double offset = (1 - p.clamp(-0.2, 1.25)) * distance;
              return Transform.translate(
                offset: Offset(0, offset),
                child: child,
              );
            },
          ),
        );

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
          child: Semantics(
            label: widget.semanticLabel,
            child: SheetProgressScope(
              animation: _controller,
              hub: _hub ?? _localHub,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  widget.backdrop,
                  RepaintBoundary(child: widget.hero),
                  positionedSheet,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DragHandle extends StatelessWidget {
  const _DragHandle({required this.onTap, this.semanticLabel});

  final VoidCallback onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      scale: 0.94,
      onTap: onTap,
      child: Semantics(
        button: true,
        label:
            semanticLabel ??
            MaterialLocalizations.of(context).modalBarrierDismissLabel,
        child: SizedBox(
          height: AppSpacing.xxl,
          child: Center(
            child: Container(
              width: GlassTokens.dragHandleWidth,
              height: GlassTokens.dragHandleHeight,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.40),
                borderRadius: BorderRadius.circular(
                  GlassTokens.dragHandleHeight,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
