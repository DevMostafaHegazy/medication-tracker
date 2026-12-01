import 'package:material_ui/material_ui.dart';

import '../theme/motion.dart';
import '../utils/haptics.dart';

/// Spring press feedback for every tappable surface.
///
/// Feedback begins on pointer down, before the tap gesture arena resolves, and
/// reverses immediately on cancel, drag-out, or release. The release spring is
/// allowed to overshoot by roughly 1% and settle.
class PressScale extends StatefulWidget {
  const PressScale({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scale = 0.96,
    this.haptic = true,
    this.hapticType = HapticType.tap,
    this.behavior = HitTestBehavior.opaque,
    this.brightnessLift = 0,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scale;
  final bool haptic;
  final HapticType hapticType;
  final HitTestBehavior behavior;

  /// Subtle brightness added while pressed. Used on compact controls where
  /// the extra layer is cheap; large cards rely on scale alone.
  final double brightnessLift;

  @override
  State<PressScale> createState() => _PressScaleState();
}

enum HapticType { tap, select }

class _PressScaleState extends State<PressScale>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  int? _pointer;
  Offset? _downPosition;
  bool _pressed = false;
  bool _hapticFired = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _enabled => widget.onTap != null || widget.onLongPress != null;

  void _animateTo(double target, SpringDescription spring) {
    if (!mounted) return;
    Motion.springTo(
      _controller,
      target,
      spring: spring,
      reduceMotion: MediaQuery.disableAnimationsOf(context),
    );
  }

  void _press(PointerDownEvent event) {
    if (!_enabled) return;
    _pointer = event.pointer;
    _downPosition = event.localPosition;
    _pressed = true;
    _hapticFired = false;
    if (widget.haptic && widget.hapticType == HapticType.tap) {
      _hapticFired = true;
      Haptics.tap();
    }
    _animateTo(widget.scale, Motion.press);
  }

  void _move(PointerMoveEvent event) {
    if (event.pointer != _pointer || _downPosition == null) return;
    final double distance = (event.localPosition - _downPosition!).distance;
    if (distance > 12 && _pressed) {
      _pressed = false;
      _pointer = null;
      _animateTo(1, Motion.press);
    }
  }

  void _release(PointerEvent event) {
    if (event.pointer != _pointer) return;
    _pointer = null;
    _pressed = false;
    _animateTo(1, Motion.press);
  }

  void _cancel(PointerCancelEvent event) {
    if (event.pointer != _pointer) return;
    _pointer = null;
    _pressed = false;
    _animateTo(1, Motion.press);
  }

  void _handleTap() {
    if (widget.haptic &&
        widget.hapticType == HapticType.select &&
        !_hapticFired) {
      _hapticFired = true;
      Haptics.select();
    }
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final bool enabled = _enabled;
    return Listener(
      behavior: widget.behavior,
      onPointerDown: enabled ? _press : null,
      onPointerMove: enabled ? _move : null,
      onPointerUp: enabled ? _release : null,
      onPointerCancel: enabled ? _cancel : null,
      child: GestureDetector(
        behavior: widget.behavior,
        onTap: widget.onTap == null ? null : _handleTap,
        onLongPress: widget.onLongPress,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (BuildContext context, Widget? child) {
            return Transform.scale(scale: _controller.value, child: child);
          },
          child: widget.child,
        ),
      ),
    );
  }
}
