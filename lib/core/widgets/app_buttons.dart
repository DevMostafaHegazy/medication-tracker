import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import 'press_scale.dart';
import 'glass_container.dart';

/// Full-width primary action with optional icon.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.danger = false,
    this.expand = true,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool danger;
  final bool expand;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final Color background = danger
        ? Theme.of(context).colorScheme.error.withValues(alpha: 0.72)
        : colors.glassButtonTint;
    final Color foreground = danger
        ? Theme.of(context).colorScheme.onError
        : colors.onPrimary;
    final bool enabled = onPressed != null && !busy;
    return PressScale(
      haptic: enabled,
      brightnessLift: 0.05,
      onTap: enabled ? onPressed : null,
      child: Opacity(
        opacity: enabled ? 1 : 0.45,
        child: LightGlass(
          height: 54,
          width: expand ? double.infinity : null,
          borderRadius: AppRadii.pillRadius,
          fill: danger
              ? Theme.of(context).colorScheme.error.withValues(alpha: 0.72)
              : background,
          borderStart: Colors.white.withValues(alpha: 0.34),
          borderEnd: Colors.white.withValues(alpha: 0.08),
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.xl,
          ),
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (busy) ...<Widget>[
                CupertinoActivityIndicator(radius: 9, color: foreground),
                const SizedBox(width: AppSpacing.sm),
              ] else if (icon != null) ...<Widget>[
                Icon(icon, size: 20, color: foreground),
                const SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.labelLarge?.copyWith(color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Quiet capsule action used for secondary choices.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.foreground,
    this.background,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color? foreground;
  final Color? background;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final Color textColor = foreground ?? colors.textPrimary;
    return PressScale(
      haptic: onPressed != null,
      brightnessLift: 0.05,
      onTap: onPressed,
      child: Opacity(
        opacity: onPressed == null ? 0.45 : 1,
        child: LightGlass(
          height: 46,
          width: expand ? double.infinity : null,
          borderRadius: AppRadii.pillRadius,
          fill: background ?? colors.glassFillStrong,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.lg,
          ),
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 18, color: textColor),
                const SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.labelLarge?.copyWith(color: textColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Circular toolbar action with a guaranteed 44pt hit target.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    this.onPressed,
    this.glass = false,
    this.color,
    this.size = 22,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool glass;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final Widget iconChild = Icon(
      icon,
      size: size,
      color: color ?? context.appColors.textPrimary,
    );
    final Widget button = glass
        ? LightGlass(
            width: AppSpacing.minTouch,
            height: AppSpacing.minTouch,
            borderRadius: AppRadii.pillRadius,
            child: Center(child: iconChild),
          )
        : SizedBox(
            width: AppSpacing.minTouch,
            height: AppSpacing.minTouch,
            child: Center(child: iconChild),
          );
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: PressScale(
          onTap: onPressed,
          brightnessLift: 0.06,
          child: button,
        ),
      ),
    );
  }
}
