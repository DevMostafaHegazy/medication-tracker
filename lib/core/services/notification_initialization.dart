import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../l10n/l10n.dart';
import 'notification_channels.dart';

/// Platform initialization, including the foreground dose and test actions.
InitializationSettings buildNotificationInitializationSettings(
  AppLocalizations l10n,
) {
  final DarwinNotificationCategory actions = DarwinNotificationCategory(
    NotificationChannels.category,
    actions: <DarwinNotificationAction>[
      DarwinNotificationAction.plain('taken', l10n.notifActionTaken),
      DarwinNotificationAction.plain('snooze', l10n.notifActionSnooze),
      DarwinNotificationAction.plain('skip', l10n.notifActionSkip),
    ],
  );
  final DarwinNotificationCategory testActions = DarwinNotificationCategory(
    NotificationChannels.testCategory,
    actions: <DarwinNotificationAction>[
      DarwinNotificationAction.plain('stop', l10n.notifActionStop),
    ],
  );
  return InitializationSettings(
    android: const AndroidInitializationSettings('ic_stat_pill'),
    iOS: DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      defaultPresentAlert: true,
      defaultPresentBanner: true,
      defaultPresentList: true,
      defaultPresentSound: true,
      notificationCategories: <DarwinNotificationCategory>[
        actions,
        testActions,
      ],
    ),
  );
}
