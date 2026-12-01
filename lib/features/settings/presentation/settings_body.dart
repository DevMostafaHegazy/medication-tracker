import 'package:flutter/foundation.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/sync_service.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/press_scale.dart';
import '../../medications/widgets/form_components.dart';
import '../providers/settings_controller.dart';
import 'alert_sound_settings.dart';
import 'notification_settings.dart';
import 'settings_appearance.dart';
import 'settings_rows.dart';

/// All settings cards, separated from the screen's permission and file flows.
class SettingsBody extends ConsumerWidget {
  const SettingsBody({
    super.key,
    required this.lockBusy,
    required this.busyAction,
    required this.onAppLockChanged,
    required this.onBackup,
    required this.onRestore,
  });

  final bool lockBusy;
  final String? busyAction;
  final ValueChanged<bool> onAppLockChanged;
  final VoidCallback onBackup;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AppSettings settings = ref.watch(settingsControllerProvider);
    return SliverList.list(
      children: <Widget>[
        const AppearanceSettingsCard(),
        const SizedBox(height: AppSpacing.md),
        FormSection(
          title: l10n.notifications,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const NotificationPermissionCard(),
              if (!kIsWeb &&
                  defaultTargetPlatform == TargetPlatform.android) ...<Widget>[
                const SizedBox(height: AppSpacing.lg),
                Text(l10n.exactAlarms, style: context.texts.labelMedium),
                const SizedBox(height: AppSpacing.xxs),
                const ExactAlarmCard(),
              ],
              if (!kIsWeb &&
                  defaultTargetPlatform == TargetPlatform.android) ...[
                const SizedBox(height: AppSpacing.lg),
                SettingsActionRow(
                  icon: CupertinoIcons.battery_75_percent,
                  title: l10n.batteryGuidance,
                  subtitle: l10n.batteryGuidanceDescription,
                  onTap: () => showBatteryGuidance(context, l10n),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const AlertSoundSettingsSection(),
        const SizedBox(height: AppSpacing.md),
        FormSection(
          title: l10n.security,
          child: Column(
            children: <Widget>[
              SettingsSwitchRow(
                title: l10n.appLock,
                subtitle: l10n.appLockDescription,
                value: settings.appLock,
                busy: lockBusy,
                onChanged: onAppLockChanged,
              ),
              const SizedBox(height: AppSpacing.sm),
              SettingsSwitchRow(
                title: l10n.privacy,
                subtitle: l10n.privacyDescription,
                value: settings.hideNotificationNames,
                onChanged: (bool value) {
                  ref
                      .read(settingsControllerProvider.notifier)
                      .setHideNotificationNames(value);
                  ref.read(syncServiceProvider).sync(checkRefills: false);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        FormSection(
          title: l10n.data,
          child: Column(
            children: <Widget>[
              SettingsActionRow(
                icon: CupertinoIcons.doc_text,
                title: l10n.reports,
                subtitle: l10n.reportsDescription,
                onTap: () => context.push('/reports'),
              ),
              const SizedBox(height: AppSpacing.sm),
              SettingsActionRow(
                icon: CupertinoIcons.square_arrow_up,
                title: l10n.backup,
                subtitle: l10n.backupDescription,
                busy: busyAction == 'backup',
                onTap: onBackup,
              ),
              const SizedBox(height: AppSpacing.sm),
              SettingsActionRow(
                icon: CupertinoIcons.tray_arrow_down,
                title: l10n.restore,
                subtitle: l10n.restoreDescription,
                busy: busyAction == 'restore',
                onTap: onRestore,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        FormSection(
          title: l10n.about,
          child: SettingsActionRow(
            icon: CupertinoIcons.info_circle,
            title: l10n.aboutApp,
            subtitle: l10n.versionLabel,
            onTap: () => context.push('/about'),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        PressScale(
          onTap: () => context.push('/notice'),
          child: Semantics(
            button: true,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                vertical: AppSpacing.sm,
              ),
              child: Text(
                l10n.settingsReminderFooter,
                textAlign: TextAlign.center,
                style: context.texts.bodySmall?.copyWith(
                  color: context.appColors.textSecondary,
                  decoration: TextDecoration.underline,
                  decorationColor: context.appColors.textSecondary,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }
}
