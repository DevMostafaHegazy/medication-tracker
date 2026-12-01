import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../theme/motion.dart';
import 'glass_container.dart';
import 'press_scale.dart';

/// Glass segmented control with a spring-sliding, subtly stretching selection.
class GlassSegmentedControl extends StatefulWidget {
  const GlassSegmentedControl({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    this.height = 46,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final double height;

  @override
  State<GlassSegmentedControl> createState() => _GlassSegmentedControlState();
}

class _GlassSegmentedControlState extends State<GlassSegmentedControl>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: widget.selectedIndex.toDouble(),
  );

  @override
  void didUpdateWidget(covariant GlassSegmentedControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      Motion.springTo(
        _controller,
        widget.selectedIndex.toDouble(),
        spring: Motion.snappy,
        reduceMotion: MediaQuery.disableAnimationsOf(context),
      );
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
    return LightGlass(
      borderRadius: AppRadii.pillRadius,
      height: widget.height,
      padding: const EdgeInsets.all(AppSpacing.xs),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double segmentWidth =
              constraints.maxWidth / widget.labels.length;
          return Stack(
            children: <Widget>[
              AnimatedBuilder(
                animation: _controller,
                builder: (BuildContext context, Widget? child) {
                  final double raw = _controller.value;
                  final double position = raw.clamp(
                    0.0,
                    (widget.labels.length - 1).toDouble(),
                  );
                  final double stretch =
                      1 + math.min(_controller.velocity.abs() / 1600, 0.07);
                  final double x = rtl
                      ? constraints.maxWidth - segmentWidth * (position + 1)
                      : segmentWidth * position;
                  return Positioned(
                    left: x,
                    top: 0,
                    bottom: 0,
                    width: segmentWidth,
                    child: Transform.scale(
                      scaleX: stretch,
                      alignment: Alignment.center,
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
                    for (int index = 0; index < widget.labels.length; index++)
                      Expanded(
                        child: PressScale(
                          scale: 0.97,
                          hapticType: HapticType.select,
                          onTap: () => widget.onChanged(index),
                          child: Semantics(
                            button: true,
                            selected: index == widget.selectedIndex,
                            child: Center(
                              child: AnimatedDefaultTextStyle(
                                duration: Motion.respect(context, Motion.fast),
                                curve: Motion.easeOut,
                                style:
                                    context.texts.labelMedium?.copyWith(
                                      fontSize: 13.5,
                                      fontWeight: index == widget.selectedIndex
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                      color: index == widget.selectedIndex
                                          ? colors.textPrimary
                                          : colors.textPrimary,
                                    ) ??
                                    const TextStyle(),
                                child: Padding(
                                  padding:
                                      const EdgeInsetsDirectional.symmetric(
                                        horizontal: AppSpacing.xs,
                                      ),
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      widget.labels[index],
                                      maxLines: 1,
                                      softWrap: false,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
