import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/directional_chevron.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../core/theme/app_shapes.dart';

/// Title, explanation, and iOS-style switch row.
class SettingsSwitchRow extends StatelessWidget {
  const SettingsSwitchRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.busy = false,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: context.texts.titleSmall),
              const SizedBox(height: AppSpacing.xxs),
              Text(subtitle, style: context.texts.bodySmall),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        if (busy)
          SizedBox(
            width: 36,
            height: 32,
            child: const Center(child: CupertinoActivityIndicator(radius: 9)),
          )
        else
          AppSwitch(value: value, onChanged: onChanged),
      ],
    );
  }
}

/// Icon, explanation, and navigation row.
class SettingsActionRow extends StatelessWidget {
  const SettingsActionRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.busy = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: busy ? null : onTap,
      child: Row(
        children: <Widget>[
          LightGlass(
            width: 38,
            height: 38,
            borderRadius: AppShapes.smallRadius,
            selected: true,
            child: Center(
              child: Icon(icon, size: 18, color: context.appColors.textPrimary),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: context.texts.titleSmall),
                const SizedBox(height: AppSpacing.xxs),
                Text(subtitle, style: context.texts.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          if (busy)
            const CupertinoActivityIndicator(radius: 9)
          else
            DirectionalChevron(
              size: 15,
              color: context.appColors.textSecondary,
            ),
        ],
      ),
    );
  }
}
