import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/sync_service.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/services/system_settings_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/glass_sheet.dart';
import '../../../core/widgets/skeleton.dart';
import '../providers/notification_permissions.dart';
import '../../../core/services/toast_service.dart';

/// Notification permission state and system shortcuts.
class NotificationPermissionCard extends ConsumerWidget {
  const NotificationPermissionCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<NotificationPermissionStatus> async = ref.watch(
      notificationPermissionsProvider,
    );
    return async.when(
      loading: () => const SkeletonBox(height: 44),
      error: (Object error, StackTrace stack) => Text(l10n.notAvailable),
      data: (NotificationPermissionStatus status) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              status.notificationsAllowed
                  ? l10n.notificationsAllowed
                  : l10n.notificationsDenied,
              style: context.texts.titleSmall,
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              status.notificationsAllowed
                  ? l10n.notificationsDescription
                  : l10n.notificationsDeniedBody,
              style: context.texts.bodySmall,
            ),
            const SizedBox(height: AppSpacing.md),
            if (!status.notificationsAllowed) ...<Widget>[
              SecondaryButton(
                label: l10n.allowNotifications,
                icon: CupertinoIcons.bell,
                expand: true,
                onPressed: () async {
                  final NotificationPermissionStatus next = await ref
                      .read(syncServiceProvider)
                      .requestPermissions();
                  ref.invalidate(notificationPermissionsProvider);
                  if (!context.mounted) return;
                  if (next.notificationsAllowed) {
                    toast.success(l10n.notificationsPermissionGranted);
                  } else {
                    toast.error(l10n.notificationsOffSnack);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            SecondaryButton(
              label: l10n.openSettings,
              icon: CupertinoIcons.settings,
              expand: true,
              onPressed: () =>
                  SystemSettingsService().openNotificationSettings(),
            ),
          ],
        );
      },
    );
  }
}

/// Exact alarm state and request controls.
/// Shared battery-optimization guidance used by both notification sections.
Future<void> showBatteryGuidance(
  BuildContext context,
  AppLocalizations l10n,
) async {
  await showGlassMessage(
    context: context,
    title: l10n.batteryGuidanceTitle,
    message: l10n.batteryGuidanceBody,
    closeLabel: l10n.close,
    extra: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(l10n.batteryGuidanceSteps, style: context.texts.bodySmall),
        const SizedBox(height: AppSpacing.sm),
        Text(l10n.batteryGuidanceHint, style: context.texts.bodySmall),
        const SizedBox(height: AppSpacing.md),
        SecondaryButton(
          label: l10n.openSettings,
          icon: CupertinoIcons.settings,
          onPressed: () => SystemSettingsService().openBatterySettings(),
        ),
      ],
    ),
  );
}

class ExactAlarmCard extends ConsumerWidget {
  const ExactAlarmCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<NotificationPermissionStatus> async = ref.watch(
      notificationPermissionsProvider,
    );
    return async.when(
      loading: () => const SkeletonBox(height: 40),
      error: (Object error, StackTrace stack) => Text(l10n.notAvailable),
      data: (NotificationPermissionStatus status) {
        final bool allowed = status.exactAlarmsAllowed;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              allowed ? l10n.exactAlarmsAllowed : l10n.exactAlarmsDenied,
              style: context.texts.bodyMedium?.copyWith(
                color: context.appColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(l10n.exactAlarmsDescription, style: context.texts.bodySmall),
            if (!allowed) ...<Widget>[
              const SizedBox(height: AppSpacing.md),
              SecondaryButton(
                label: l10n.allowExactAlarms,
                expand: true,
                onPressed: () async {
                  await ref.read(syncServiceProvider).requestPermissions();
                  ref.invalidate(notificationPermissionsProvider);
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              SecondaryButton(
                label: l10n.openSettings,
                icon: CupertinoIcons.settings,
                expand: true,
                onPressed: () =>
                    SystemSettingsService().openNotificationSettings(),
              ),
            ],
          ],
        );
      },
    );
  }
}
