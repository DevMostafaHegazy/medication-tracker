import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../layout/app_layout.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../theme/motion.dart';
import '../utils/haptics.dart';
import 'glass_container.dart';
import 'press_scale.dart';

/// One destination in the floating glass tab bar.
class GlassTabItem {
  const GlassTabItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
}

/// A floating capsule tab bar with a spring-driven, draggable selection pill.
class GlassTabBar extends StatefulWidget {
  const GlassTabBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onSelected,
  });

  final List<GlassTabItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  State<GlassTabBar> createState() => _GlassTabBarState();
}

class _GlassTabBarState extends State<GlassTabBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: widget.currentIndex.toDouble(),
  );

  double _itemWidth = 0;
  bool _dragging = false;
  int _lastTicked = -1;

  @override
  void didUpdateWidget(covariant GlassTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex && !_dragging) {
      _animateTo(widget.currentIndex.toDouble());
    }
  }

  void _animateTo(double target) {
    Motion.springTo(
      _controller,
      target,
      spring: Motion.snappy,
      reduceMotion: MediaQuery.disableAnimationsOf(context),
    );
  }

  double _logicalFromDx(double dx, bool rtl) {
    if (_itemWidth <= 0) return 0;
    final double visual = (dx / _itemWidth).clamp(
      0.0,
      (widget.items.length - 1).toDouble(),
    );
    return rtl ? widget.items.length - 1 - visual : visual;
  }

  void _onDragStart(DragStartDetails details, bool rtl) {
    _dragging = true;
    _lastTicked = _controller.value.round();
    _controller.stop();
  }

  void _onDragUpdate(DragUpdateDetails details, bool rtl) {
    final double next = _logicalFromDx(details.localPosition.dx, rtl);
    _controller.value = next;
    final int tick = next.round();
    if (tick != _lastTicked) {
      _lastTicked = tick;
      Haptics.select();
    }
  }

  void _onDragEnd(DragEndDetails details, bool rtl) {
    _dragging = false;
    final double position = _controller.value;
    final double logicalVelocity = rtl
        ? -details.velocity.pixelsPerSecond.dx
        : details.velocity.pixelsPerSecond.dx;
    final double target = Motion.projectedIndex(
      position: position,
      velocity: logicalVelocity,
      itemExtent: _itemWidth,
      count: widget.items.length,
    );
    _animateTo(target);
    final int index = target.round();
    if (index != widget.currentIndex) {
      Haptics.select();
      widget.onSelected(index);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        bottom: AppLayout.tabBarBottomMargin,
      ),
      child: GlassContainer(
        height: AppLayout.tabBarHeight,
        borderRadius: AppRadii.pillRadius,
        blurSigma: GlassTokens.blurSigma,
        fill: colors.glassNavigationFill,
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            _itemWidth = constraints.maxWidth / widget.items.length;
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragStart: (DragStartDetails details) =>
                  _onDragStart(details, rtl),
              onHorizontalDragUpdate: (DragUpdateDetails details) =>
                  _onDragUpdate(details, rtl),
              onHorizontalDragEnd: (DragEndDetails details) =>
                  _onDragEnd(details, rtl),
              child: Stack(
                children: <Widget>[
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (BuildContext context, Widget? child) {
                      final double position = _controller.value.clamp(
                        0.0,
                        (widget.items.length - 1).toDouble(),
                      );
                      final double stretch = _dragging
                          ? 1.02
                          : Motion.stretchForVelocity(
                              _controller.velocity,
                              maxStretch: 0.05,
                            );
                      final double x = rtl
                          ? constraints.maxWidth - _itemWidth * (position + 1)
                          : _itemWidth * position;
                      return Positioned(
                        left: x + AppSpacing.xxs,
                        top: AppSpacing.xs,
                        bottom: AppSpacing.xs,
                        width: math.max(0, _itemWidth - AppSpacing.xs),
                        child: Transform.scale(
                          scaleX: stretch,
                          child: LightGlass(
                            borderRadius: AppRadii.pillRadius,
                            selected: true,
                            fill: colors.glassSelectionFill,
                            borderStart: colors.glassEdgeBright,
                            borderEnd: colors.glassEdgeDim,
                            child: const SizedBox.expand(),
                          ),
                        ),
                      );
                    },
                  ),
                  Positioned.fill(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        for (
                          int index = 0;
                          index < widget.items.length;
                          index++
                        )
                          Expanded(
                            child: PressScale(
                              scale: 0.94,
                              haptic: false,
                              brightnessLift: 0.04,
                              onTap: () {
                                if (index != widget.currentIndex) {
                                  Haptics.select();
                                  widget.onSelected(index);
                                }
                              },
                              child: Semantics(
                                button: true,
                                selected: index == widget.currentIndex,
                                label: widget.items[index].label,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    Icon(
                                      index == widget.currentIndex
                                          ? widget.items[index].activeIcon
                                          : widget.items[index].icon,
                                      size: 21,
                                      color: index == widget.currentIndex
                                          ? colors.textPrimary
                                          : colors.textSecondary,
                                    ),
                                    const SizedBox(height: AppSpacing.xxs),
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        widget.items[index].label,
                                        maxLines: 1,
                                        softWrap: false,
                                        style: context.texts.labelSmall
                                            ?.copyWith(
                                              fontSize: 10,
                                              height: 1.1,
                                              fontWeight:
                                                  index == widget.currentIndex
                                                  ? FontWeight.w600
                                                  : FontWeight.w500,
                                              color:
                                                  index == widget.currentIndex
                                                  ? colors.textPrimary
                                                  : colors.textSecondary,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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
    );
  }
}
