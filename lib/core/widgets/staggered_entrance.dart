import 'package:material_ui/material_ui.dart';

import '../theme/motion.dart';
import 'glass_config.dart';

/// One-time, subtle fade-and-rise entrance with a choreographed stagger.
///
/// The stagger is folded into a single vsync-driven controller interval, so no
/// timers are scheduled and the whole entrance finishes in under 400 ms.
class StaggeredEntrance extends StatefulWidget {
  const StaggeredEntrance({super.key, required this.child, this.index = 0});

  final Widget child;
  final int index;

  @override
  State<StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final bool _lite = GlassConfig.isLite;
  late final Duration _delay = Duration(
    milliseconds: (widget.index * (_lite ? 22 : Motion.stagger * 1000))
        .round()
        .clamp(0, _lite ? 100 : Motion.maxEntranceDelay.inMilliseconds),
  );
  late final Duration _total =
      _delay + (_lite ? const Duration(milliseconds: 160) : Motion.medium);
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _total,
  );
  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Interval(
      _delay.inMicroseconds / _total.inMicroseconds,
      1,
      curve: Motion.easeOut,
    ),
  );

  @override
  void initState() {
    super.initState();
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    if (!GlassPerformanceMonitor.optionalAnimations.value) {
      return widget.child;
    }
    return AnimatedBuilder(
      animation: _animation,
      child: widget.child,
      builder: (BuildContext context, Widget? child) {
        final double value = _animation.value;
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 12),
            child: Transform.scale(scale: 0.985 + value * 0.015, child: child),
          ),
        );
      },
    );
  }
}
