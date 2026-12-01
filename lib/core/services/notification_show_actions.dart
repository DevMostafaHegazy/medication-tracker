import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../constants/alert_sounds.dart';
import '../l10n/l10n.dart';
import 'notification_channels.dart';
import 'notification_details_factory.dart';
import 'notification_payload.dart';
import 'notification_service.dart';

int _testAlertGeneration = 0;

/// Immediate (non-scheduled) alerts. Kept separate so the scheduling boundary
/// stays small; callers get these through the notification service import.
extension NotificationShowActions on NotificationService {
  Future<void> showTestDose({
    required AppLocalizations l10n,
    required AlertSound sound,
    required bool persistent,
    required bool vibrate,
  }) async {
    final int generation = ++_testAlertGeneration;
    await plugin.show(
      id: NotificationPayload.testId,
      title: l10n.alertTestTitle,
      body: l10n.alertTestBody,
      notificationDetails: NotificationDetailsFactory.testDose(
        l10n: l10n,
        channelId: NotificationChannels.dose(sound, vibrate),
        sound: sound,
        persistent: persistent,
        vibrate: vibrate,
      ),
    );
    // iOS has no timeoutAfter; the timer gives every platform the same 30s cap.
    unawaited(
      Future<void>.delayed(const Duration(seconds: 30), () {
        if (_testAlertGeneration == generation) {
          plugin.cancel(id: NotificationPayload.testId);
        }
      }),
    );
  }

  Future<void> showRefill({
    required int id,
    required String title,
    required String body,
    required AppLocalizations l10n,
  }) async {
    final NotificationDetails details = NotificationDetailsFactory.refill(l10n);
    await plugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: details,
    );
  }
}
