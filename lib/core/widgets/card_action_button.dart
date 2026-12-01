import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/app_tokens.dart';
import '../theme/motion.dart';
import '../theme/app_typography.dart';
import 'glass_container.dart';
import 'press_scale.dart';

/// Small icon and label action designed for dose cards.
class CardActionButton extends StatelessWidget {
  const CardActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.foreground,
    required this.background,
    this.busy = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color foreground;
  final Color background;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      haptic: onPressed != null,
      brightnessLift: 0.06,
      onTap: onPressed,
      child: AnimatedOpacity(
        duration: Motion.respect(context, Motion.fast),
        curve: Motion.easeOut,
        opacity: onPressed == null ? 0.55 : 1,
        child: LightGlass(
          height: 42,
          borderRadius: AppRadii.pillRadius,
          fill: background,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.md,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (busy)
                CupertinoActivityIndicator(radius: 8, color: foreground)
              else
                Icon(icon, size: 17, color: foreground),
              const SizedBox(width: AppSpacing.xs),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.labelMedium?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
