import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart' show Theme, Brightness;

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../theme/motion.dart';
import '../utils/haptics.dart';
import 'glass_container.dart';
import 'press_scale.dart';

/// A material-agnostic initials avatar used for doctors.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({
    super.key,
    required this.initials,
    this.size = 52,
    this.background,
    this.foreground,
  });

  final String initials;
  final double size;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    return LightGlass(
      width: size,
      height: size,
      borderRadius: AppRadii.pillRadius,
      tint: background ?? colors.sectionMidday,
      tintStrength: 0.20,
      child: Center(
        child: Text(
          initials,
          maxLines: 1,
          style: context.texts.titleMedium?.copyWith(
            fontSize: size * 0.34,
            color: foreground ?? colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// iOS-style switch with consistent active color and haptics.
class AppSwitch extends StatefulWidget {
  const AppSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  State<AppSwitch> createState() => _AppSwitchState();
}

class _AppSwitchState extends State<AppSwitch>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: widget.value ? 1 : 0,
  );

  @override
  void didUpdateWidget(covariant AppSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      Motion.springTo(
        _controller,
        widget.value ? 1 : 0,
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
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final bool enabled = widget.onChanged != null;
    final Color activeTrack = dark
        ? const Color(0xD9FFFFFF)
        : const Color(0xD91E1F24);
    final Color offKnob = const Color(0xFFFFFFFF);
    final Color onKnob = dark ? colors.background : const Color(0xFFFFFFFF);
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: PressScale(
        haptic: false,
        onTap: !enabled
            ? null
            : () {
                Haptics.select();
                widget.onChanged!(!widget.value);
              },
        child: SizedBox(
          width: 52,
          height: 32,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (BuildContext context, Widget? child) {
              final double t = _controller.value.clamp(0.0, 1.0);
              return Stack(
                children: <Widget>[
                  Positioned.fill(
                    child: LightGlass(
                      borderRadius: AppRadii.pillRadius,
                      fill: Color.lerp(colors.glassFill, activeTrack, t),
                      child: const SizedBox.expand(),
                    ),
                  ),
                  Positioned(
                    top: 3,
                    left: 3 + t * 20,
                    width: 26,
                    height: 26,
                    child: DecoratedBox(
                      decoration: ShapeDecoration(
                        color: Color.lerp(offKnob, onKnob, t),
                        shape: const StadiumBorder(),
                        shadows: const <BoxShadow>[
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Small, non-interactive label capsule.
class AppChip extends StatelessWidget {
  const AppChip({
    super.key,
    required this.label,
    this.icon,
    this.background,
    this.foreground,
    this.dense = false,
  });

  final String label;
  final IconData? icon;
  final Color? background;
  final Color? foreground;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final Color ink = foreground ?? context.appColors.textSecondary;
    return LightGlass(
      borderRadius: AppRadii.pillRadius,
      tint: background,
      tintStrength: 0.18,
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: dense ? AppSpacing.sm : AppSpacing.md,
        vertical: dense ? 4 : AppSpacing.xs + 2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: dense ? 13 : 15, color: ink),
            const SizedBox(width: AppSpacing.xxs + 2),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.texts.labelSmall?.copyWith(
                color: ink,
                fontWeight: FontWeight.w600,
                fontSize: dense ? 11 : 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Round section title with an optional trailing action.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppSpacing.xl,
        bottom: AppSpacing.md,
      ),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(title, style: context.texts.titleMedium)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// Text action that respects the 44pt touch target.
class TextAction extends StatelessWidget {
  const TextAction({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final Color ink = color ?? context.appColors.primary;
    return PressScale(
      onTap: onPressed,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.minTouch),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              label,
              style: context.texts.labelMedium?.copyWith(
                color: ink,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (icon != null) ...<Widget>[
              const SizedBox(width: AppSpacing.xs),
              Icon(icon, size: 15, color: ink),
            ],
          ],
        ),
      ),
    );
  }
}
