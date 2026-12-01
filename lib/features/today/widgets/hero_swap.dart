import 'package:material_ui/material_ui.dart';

import '../../../core/theme/motion.dart';
import '../../../core/widgets/glass_config.dart';

/// Two-phase hero swap: the old copy leaves upward, the new copy enters from
/// below with the hero spring values. It is interruptible and never stacks.
class HeroSwap extends StatefulWidget {
  const HeroSwap({super.key, required this.identity, required this.child});

  final String identity;
  final Widget child;

  @override
  State<HeroSwap> createState() => _HeroSwapState();
}

class _HeroSwapState extends State<HeroSwap> with TickerProviderStateMixin {
  late final bool _lite = GlassConfig.isLite;
  late final AnimationController _out = AnimationController(
    vsync: this,
    duration: _lite ? const Duration(milliseconds: 140) : Motion.heroExit,
    value: 1,
  );
  late final AnimationController _in = AnimationController(
    vsync: this,
    duration: _lite ? const Duration(milliseconds: 280) : Motion.heroEnter,
    value: 1,
  );
  late Widget _current = widget.child;
  Widget? _pending;
  Widget? _previous;

  @override
  void initState() {
    super.initState();
    _out.addStatusListener((AnimationStatus status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {
          _current = _pending ?? _current;
          _pending = null;
          _previous = null;
        });
        _in.forward(from: 0);
      }
    });
  }

  @override
  void didUpdateWidget(covariant HeroSwap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.identity == widget.identity) {
      if (_pending == null) {
        _current = widget.child;
      } else {
        _pending = widget.child;
      }
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _out.stop();
      _in.stop();
      _previous = null;
      _pending = null;
      _current = widget.child;
      _out.value = 1;
      _in.value = 1;
      return;
    }
    _out.stop();
    _in.stop();
    _previous = _current;
    _pending = widget.child;
    _in.value = 0;
    _out.forward(from: 0);
  }

  @override
  void dispose() {
    _out.dispose();
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget current = _pending != null
        ? const SizedBox.shrink()
        : FadeTransition(
            opacity: CurvedAnimation(parent: _in, curve: Motion.easeOut),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.08),
                end: Offset.zero,
              ).animate(CurvedAnimation(parent: _in, curve: Motion.easeOut)),
              child: _current,
            ),
          );
    final Widget? previous = _previous == null
        ? null
        : FadeTransition(
            opacity: ReverseAnimation(
              CurvedAnimation(parent: _out, curve: Motion.easeIn),
            ),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: Offset.zero,
                end: const Offset(0, -0.07),
              ).animate(CurvedAnimation(parent: _out, curve: Motion.easeIn)),
              child: _previous,
            ),
          );
    return Stack(
      alignment: AlignmentDirectional.topStart,
      children: <Widget>[if (previous != null) previous, current],
    );
  }
}

/// One-shot staggered rise used by the hero lines.
class StaggeredHeroLine extends StatefulWidget {
  const StaggeredHeroLine({
    super.key,
    required this.index,
    required this.child,
  });

  final int index;
  final Widget child;

  @override
  State<StaggeredHeroLine> createState() => _StaggeredHeroLineState();
}

class _StaggeredHeroLineState extends State<StaggeredHeroLine>
    with SingleTickerProviderStateMixin {
  late final bool _lite = GlassConfig.isLite;
  late final Duration _duration = _lite
      ? const Duration(milliseconds: 260)
      : Motion.heroEnter;
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _duration,
  );
  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Interval(
      (widget.index * (_lite ? 22 : 46) / _duration.inMilliseconds).clamp(
        0.0,
        0.4,
      ),
      1,
      curve: Motion.easeOut,
    ),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context) ||
        !GlassPerformanceMonitor.optionalAnimations.value) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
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
        return Opacity(
          opacity: _animation.value,
          child: Transform.translate(
            offset: Offset(0, (1 - _animation.value) * 12),
            child: child,
          ),
        );
      },
    );
  }
}
