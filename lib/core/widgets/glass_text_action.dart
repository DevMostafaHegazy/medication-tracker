import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import 'glass_container.dart';
import 'press_scale.dart';

/// A compact secondary glass text action used for Undo controls.
class GlassTextAction extends StatelessWidget {
  const GlassTextAction({
    super.key,
    required this.label,
    required this.onPressed,
    this.foreground,
    this.fill,
    this.icon,
    this.height = 36,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color? foreground;
  final Color? fill;
  final IconData? icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    final Color ink = foreground ?? context.appColors.textPrimary;
    return PressScale(
      onTap: onPressed,
      child: Semantics(
        button: true,
        child: LightGlass(
          height: height,
          borderRadius: AppRadii.pillRadius,
          fill: fill ?? context.appColors.glassFillStrong,
          constraints: const BoxConstraints(maxWidth: 184),
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.md,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.labelMedium?.copyWith(
                    color: ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (icon != null) ...<Widget>[
                const SizedBox(width: AppSpacing.xs),
                Icon(icon, size: 14, color: ink),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
