import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/sync_service.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/glass_segmented_control.dart';
import '../../medications/widgets/form_components.dart';
import '../providers/settings_controller.dart';
import 'settings_rows.dart';

/// Appearance, glass tier, motion, and refresh choices.
class AppearanceSettingsCard extends ConsumerWidget {
  const AppearanceSettingsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AppSettings settings = ref.watch(settingsControllerProvider);
    return FormSection(
      title: l10n.appearance,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(l10n.theme, style: context.texts.labelMedium),
          const SizedBox(height: AppSpacing.sm),
          GlassSegmentedControl(
            labels: <String>[l10n.themeSystem, l10n.themeLight, l10n.themeDark],
            selectedIndex: settings.themePreference.index,
            onChanged: (int index) {
              ref
                  .read(settingsControllerProvider.notifier)
                  .setTheme(AppThemePreference.values[index]);
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.language, style: context.texts.labelMedium),
          const SizedBox(height: AppSpacing.sm),
          GlassSegmentedControl(
            labels: <String>[l10n.english, l10n.arabic],
            selectedIndex: settings.locale.languageCode == 'ar' ? 1 : 0,
            onChanged: (int index) {
              ref
                  .read(settingsControllerProvider.notifier)
                  .setLocale(Locale(index == 1 ? 'ar' : 'en'));
              ref.read(syncServiceProvider).sync(checkRefills: false);
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.glassQuality, style: context.texts.labelMedium),
          const SizedBox(height: AppSpacing.xxs),
          Text(l10n.glassQualityDescription, style: context.texts.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          GlassSegmentedControl(
            labels: <String>[l10n.glassQualityLite, l10n.glassQualityFull],
            selectedIndex: settings.glassQuality.index,
            onChanged: (int index) {
              ref
                  .read(settingsControllerProvider.notifier)
                  .setGlassQuality(GlassQuality.values[index]);
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.animations, style: context.texts.labelMedium),
          const SizedBox(height: AppSpacing.xxs),
          Text(l10n.animationsDescription, style: context.texts.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          GlassSegmentedControl(
            labels: <String>[l10n.animationsFull, l10n.animationsReduced],
            selectedIndex: settings.animations.index,
            onChanged: (int index) {
              ref
                  .read(settingsControllerProvider.notifier)
                  .setAnimations(AnimationMode.values[index]);
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.maxRefreshRate, style: context.texts.labelMedium),
          const SizedBox(height: AppSpacing.xxs),
          Text(l10n.maxRefreshRateDescription, style: context.texts.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          GlassSegmentedControl(
            labels: <String>[l10n.refreshAuto, l10n.refreshSixty],
            selectedIndex: settings.refreshRate.index,
            onChanged: (int index) {
              ref
                  .read(settingsControllerProvider.notifier)
                  .setRefreshRate(RefreshRateMode.values[index]);
            },
          ),
          const SizedBox(height: AppSpacing.md),
          SettingsSwitchRow(
            title: l10n.largeText,
            subtitle: l10n.largeTextDescription,
            value: settings.largeText,
            onChanged: (bool value) => ref
                .read(settingsControllerProvider.notifier)
                .setLargeText(value),
          ),
          const SizedBox(height: AppSpacing.sm),
          SettingsSwitchRow(
            title: l10n.reduceTransparency,
            subtitle: l10n.reduceTransparencyDescription,
            value: settings.reduceTransparency,
            onChanged: (bool value) => ref
                .read(settingsControllerProvider.notifier)
                .setReduceTransparency(value),
          ),
        ],
      ),
    );
  }
}
