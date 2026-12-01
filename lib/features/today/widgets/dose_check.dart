import 'dart:ui' show PathMetric;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/motion.dart';
import '../../../core/widgets/press_scale.dart';

class DoseCheckButton extends StatelessWidget {
  const DoseCheckButton({
    super.key,
    required this.taken,
    required this.skipped,
    required this.busy,
    required this.ink,
    required this.onTap,
  });

  final bool taken;
  final bool skipped;
  final bool busy;
  final Color ink;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    return PressScale(
      scale: 0.86,
      onTap: busy || taken || skipped ? null : onTap,
      child: Semantics(
        button: true,
        toggled: taken,
        label: context.l10n.taken,
        child: SizedBox(
          width: AppSpacing.minTouch,
          height: AppSpacing.minTouch,
          child: Center(
            child: AnimatedContainer(
              duration: Motion.respect(context, Motion.checkDraw),
              curve: Motion.easeOut,
              width: 27,
              height: 27,
              decoration: BoxDecoration(
                color: taken
                    ? colors.taken
                    : skipped
                    ? ink.withValues(alpha: 0.14)
                    : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: taken
                      ? Colors.white.withValues(alpha: 0.72)
                      : ink.withValues(alpha: 0.55),
                  width: taken ? 1.4 : 1.2,
                ),
              ),
              child: skipped
                  ? Icon(
                      CupertinoIcons.forward,
                      size: 13,
                      color: ink.withValues(alpha: 0.75),
                    )
                  : _DrawnCheck(active: taken),
            ),
          ),
        ),
      ),
    );
  }
}

class _DrawnCheck extends StatefulWidget {
  const _DrawnCheck({required this.active});

  final bool active;

  @override
  State<_DrawnCheck> createState() => _DrawnCheckState();
}

class _DrawnCheckState extends State<_DrawnCheck>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: 0,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    Motion.springTo(
      _controller,
      widget.active ? 1 : 0,
      spring: Motion.snappy,
      reduceMotion: MediaQuery.disableAnimationsOf(context),
    );
  }

  @override
  void didUpdateWidget(covariant _DrawnCheck oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active == widget.active) return;
    Motion.springTo(
      _controller,
      widget.active ? 1 : 0,
      spring: Motion.snappy,
      reduceMotion: MediaQuery.disableAnimationsOf(context),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        final double t = _controller.value.clamp(0.0, 1.0);
        final double scale = (0.65 + 0.35 * _controller.value).clamp(0.4, 1.15);
        return Transform.scale(
          scale: scale,
          child: CustomPaint(
            painter: _CheckPainter(progress: t),
            size: const Size(13, 13),
          ),
        );
      },
    );
  }
}

class _CheckPainter extends CustomPainter {
  const _CheckPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final Path path = Path()
      ..moveTo(size.width * 0.10, size.height * 0.55)
      ..lineTo(size.width * 0.40, size.height * 0.82)
      ..lineTo(size.width * 0.92, size.height * 0.18);
    final PathMetric metric = path.computeMetrics().first;
    final Paint paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(metric.extractPath(0, metric.length * progress), paint);
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
