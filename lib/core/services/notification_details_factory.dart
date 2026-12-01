import 'dart:typed_data';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../constants/alert_sounds.dart';
import '../l10n/l10n.dart';
import 'notification_channels.dart';

/// Builds the platform-specific notification presentation and action buttons.
abstract final class NotificationDetailsFactory {
  static NotificationDetails dose({
    required AppLocalizations l10n,
    required bool hideName,
    required String channelId,
    required AlertSound sound,
    required bool persistent,
    required bool insistent,
    required bool vibrate,
    required Duration? timeoutAfter,
    required String doseKey,
  }) {
    return _dose(
      l10n: l10n,
      hideName: hideName,
      channelId: channelId,
      sound: sound,
      persistent: persistent,
      insistent: insistent,
      vibrate: vibrate,
      timeoutAfter: timeoutAfter,
      threadIdentifier: doseKey,
      test: false,
    );
  }

  /// A real dose alert with one Stop action and a 30 second safety timeout.
  static NotificationDetails testDose({
    required AppLocalizations l10n,
    required String channelId,
    required AlertSound sound,
    required bool persistent,
    required bool vibrate,
  }) {
    return _dose(
      l10n: l10n,
      hideName: false,
      channelId: channelId,
      sound: sound,
      persistent: persistent,
      insistent: persistent,
      vibrate: vibrate,
      timeoutAfter: const Duration(seconds: 30),
      threadIdentifier: 'test-alert',
      test: true,
    );
  }

  static NotificationDetails _dose({
    required AppLocalizations l10n,
    required bool hideName,
    required String channelId,
    required AlertSound sound,
    required bool persistent,
    required bool insistent,
    required bool vibrate,
    required Duration? timeoutAfter,
    required String threadIdentifier,
    required bool test,
  }) {
    final bool effectiveVibrate =
        vibrate || sound.kind == AlertSoundKind.vibrationOnly;
    final List<AndroidNotificationAction> actions = test
        ? <AndroidNotificationAction>[
            AndroidNotificationAction(
              'stop',
              l10n.notifActionStop,
              showsUserInterface: false,
              cancelNotification: true,
            ),
          ]
        : <AndroidNotificationAction>[
            AndroidNotificationAction(
              'taken',
              l10n.notifActionTaken,
              showsUserInterface: false,
              cancelNotification: true,
            ),
            AndroidNotificationAction(
              'snooze',
              l10n.notifActionSnooze,
              showsUserInterface: false,
              cancelNotification: true,
            ),
            AndroidNotificationAction(
              'skip',
              l10n.notifActionSkip,
              showsUserInterface: false,
              cancelNotification: true,
            ),
          ];
    return NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        l10n.notificationChannelMedication,
        channelDescription: l10n.notificationChannelMedicationDescription,
        importance: Importance.max,
        priority: persistent ? Priority.high : Priority.max,
        playSound: sound.playSound,
        sound: sound.isBundled && sound.rawResource != null
            ? RawResourceAndroidNotificationSound(sound.rawResource!)
            : null,
        enableVibration: effectiveVibrate,
        vibrationPattern: effectiveVibrate
            ? Int64List.fromList(<int>[0, 600, 250, 600])
            : null,
        autoCancel: false,
        ongoing: persistent,
        category: persistent
            ? AndroidNotificationCategory.alarm
            : AndroidNotificationCategory.reminder,
        visibility: hideName
            ? NotificationVisibility.private
            : NotificationVisibility.public,
        fullScreenIntent: false,
        additionalFlags: insistent
            ? Int32List.fromList(<int>[4]) // FLAG_INSISTENT
            : null,
        timeoutAfter: timeoutAfter?.inMilliseconds,
        audioAttributesUsage: persistent
            ? AudioAttributesUsage.alarm
            : AudioAttributesUsage.notification,
        actions: actions,
      ),
      iOS: DarwinNotificationDetails(
        categoryIdentifier: test
            ? NotificationChannels.testCategory
            : NotificationChannels.category,
        interruptionLevel: InterruptionLevel.timeSensitive,
        presentBanner: true,
        presentList: true,
        presentSound: true,
        sound: sound.kind == AlertSoundKind.vibrationOnly
            ? null
            : sound.iosFile,
        threadIdentifier: threadIdentifier,
      ),
    );
  }

  static NotificationDetails visit(AppLocalizations l10n) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationChannels.visit,
        l10n.notificationChannelVisit,
        channelDescription: l10n.notificationChannelVisitDescription,
        importance: Importance.high,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
      ),
      iOS: const DarwinNotificationDetails(
        interruptionLevel: InterruptionLevel.active,
      ),
    );
  }

  static NotificationDetails refill(AppLocalizations l10n) {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationChannels.refill,
        l10n.notificationChannelRefill,
        channelDescription: l10n.notificationChannelRefillDescription,
        importance: Importance.high,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
        autoCancel: true,
      ),
      iOS: const DarwinNotificationDetails(
        interruptionLevel: InterruptionLevel.active,
      ),
    );
  }
}
