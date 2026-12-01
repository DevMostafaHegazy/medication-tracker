import 'dart:ui' show lerpDouble;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';

/// Taken action over the red hero: a black tinted-glass capsule that shrinks
/// into a compact check and pops with the success haptic.
class HeroTakenButton extends StatefulWidget {
  const HeroTakenButton({
    super.key,
    required this.busy,
    required this.onTap,
    required this.label,
  });

  final bool busy;
  final VoidCallback onTap;
  final String label;

  @override
  State<HeroTakenButton> createState() => _HeroTakenButtonState();
}

class _HeroTakenButtonState extends State<HeroTakenButton>
    with TickerProviderStateMixin {
  late final AnimationController _width = AnimationController.unbounded(
    vsync: this,
    value: widget.busy ? 1 : 0,
  );
  late final AnimationController _pop = AnimationController(
    vsync: this,
    duration: Motion.medium,
  );
  late final Animation<double> _popScale = TweenSequence<double>(
    <TweenSequenceItem<double>>[
      TweenSequenceItem<double>(
        tween: Tween<double>(
          begin: 1,
          end: 1.14,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 45,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(
          begin: 1.14,
          end: 1,
        ).chain(CurveTween(curve: Motion.easeOut)),
        weight: 55,
      ),
    ],
  ).animate(_pop);
  bool _hapticFired = false;

  @override
  void initState() {
    super.initState();
    _pop.addListener(_maybeHaptic);
    if (widget.busy) _playSuccess();
  }

  @override
  void didUpdateWidget(covariant HeroTakenButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.busy && !oldWidget.busy) {
      Motion.springTo(
        _width,
        1,
        spring: Motion.snappy,
        reduceMotion: MediaQuery.disableAnimationsOf(context),
      );
      _playSuccess();
    } else if (!widget.busy && oldWidget.busy) {
      Motion.springTo(
        _width,
        0,
        spring: Motion.snappy,
        reduceMotion: MediaQuery.disableAnimationsOf(context),
      );
    }
  }

  void _playSuccess() {
    _hapticFired = false;
    _pop.forward(from: 0);
  }

  void _maybeHaptic() {
    if (!_hapticFired && _pop.value >= 0.42) {
      _hapticFired = true;
      Haptics.success();
    }
  }

  @override
  void dispose() {
    _width.dispose();
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    return PressScale(
      scale: 0.93,
      haptic: false,
      onTap: widget.busy ? null : widget.onTap,
      child: AnimatedBuilder(
        animation: Listenable.merge(<Listenable>[_width, _pop]),
        builder: (BuildContext context, Widget? child) {
          final double t = _width.value.clamp(0.0, 1.0);
          return Transform.scale(
            scale: _popScale.value,
            child: SizedBox(
              width: lerpDouble(110, 46, t),
              height: 40,
              child: LightGlass(
                borderRadius: AppRadii.pillRadius,
                fill: GlassTokens.heroButtonFill,
                borderStart: colors.glassEdgeBright,
                borderEnd: colors.glassEdgeDim,
                padding: EdgeInsets.zero,
                child: Center(
                  child: ClipRect(
                    child: AnimatedSwitcher(
                      duration: Motion.respect(context, Motion.fast),
                      switchInCurve: Motion.easeOut,
                      switchOutCurve: Motion.easeIn,
                      child: t > 0.55
                          ? Icon(
                              CupertinoIcons.checkmark,
                              key: const ValueKey<String>('check'),
                              size: 18,
                              color: colors.onHero,
                            )
                          : Text(
                              widget.label,
                              key: const ValueKey<String>('label'),
                              maxLines: 1,
                              softWrap: false,
                              textAlign: TextAlign.center,
                              style: context.texts.labelLarge?.copyWith(
                                color: colors.onHero,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
