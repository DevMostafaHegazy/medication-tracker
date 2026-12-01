import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'glass_container.dart';
import 'press_scale.dart';

/// Floating add action on the navigation glass layer.
class GlassFab extends StatelessWidget {
  const GlassFab({
    super.key,
    required this.onPressed,
    required this.tooltip,
    this.icon = CupertinoIcons.add,
  });

  final VoidCallback onPressed;
  final String tooltip;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: PressScale(
          onTap: onPressed,
          brightnessLift: 0.05,
          child: LightGlass(
            width: 58,
            height: 58,
            borderRadius: AppRadii.pillRadius,
            selected: true,
            fill: context.appColors.glassSelectionFill,
            borderStart: context.appColors.glassEdgeBright,
            borderEnd: context.appColors.glassEdgeDim,
            child: Center(
              child: Icon(icon, size: 23, color: context.appColors.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
