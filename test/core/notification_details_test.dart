import 'dart:ui' show Locale;

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/constants/alert_sounds.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/services/notification_channels.dart';
import 'package:medication_tracker/core/services/notification_details_factory.dart';

void main() {
  final AppLocalizations l10n = lookupAppLocalizations(const Locale('en'));
  final String channelId = NotificationChannels.dose(AlertSounds.polite, true);
  final String doseKey = '4:1764585600000';

  test('persistent dose alerts are insistent, ongoing, alarm-category', () {
    final NotificationDetails details = NotificationDetailsFactory.dose(
      l10n: l10n,
      hideName: false,
      channelId: channelId,
      sound: AlertSounds.polite,
      persistent: true,
      insistent: true,
      vibrate: true,
      timeoutAfter: const Duration(minutes: 2),
      doseKey: doseKey,
    );
    final AndroidNotificationDetails android = details.android!;
    expect(android.channelId, channelId);
    expect(android.importance, Importance.max);
    expect(android.priority, Priority.high);
    expect(android.ongoing, isTrue);
    expect(android.autoCancel, isFalse);
    expect(android.category, AndroidNotificationCategory.alarm);
    expect(android.additionalFlags, <int>[4]);
    expect(android.timeoutAfter, 120000);
    expect(android.fullScreenIntent, isFalse);
    expect(android.actions, hasLength(3));
    expect(
      android.actions!.map((AndroidNotificationAction action) => action.id),
      <String>['taken', 'snooze', 'skip'],
    );
    expect(
      android.actions!.every(
        (AndroidNotificationAction a) => !a.showsUserInterface,
      ),
      isTrue,
    );

    final DarwinNotificationDetails ios = details.iOS!;
    expect(ios.threadIdentifier, doseKey);
    expect(ios.interruptionLevel, InterruptionLevel.timeSensitive);
    expect(ios.sound, 'polite.wav');
  });

  test('persistent off keeps the old reminder presentation', () {
    final NotificationDetails details = NotificationDetailsFactory.dose(
      l10n: l10n,
      hideName: false,
      channelId: channelId,
      sound: AlertSounds.polite,
      persistent: false,
      insistent: false,
      vibrate: true,
      timeoutAfter: null,
      doseKey: doseKey,
    );
    final AndroidNotificationDetails android = details.android!;
    expect(android.ongoing, isFalse);
    expect(android.category, AndroidNotificationCategory.reminder);
    expect(android.additionalFlags, isNull);
    expect(android.timeoutAfter, isNull);
  });

  test('test alert has one Stop action and a 30 second timeout', () {
    final NotificationDetails details = NotificationDetailsFactory.testDose(
      l10n: l10n,
      channelId: channelId,
      sound: AlertSounds.polite,
      persistent: true,
      vibrate: true,
    );
    final AndroidNotificationDetails android = details.android!;
    expect(android.timeoutAfter, 30000);
    expect(android.actions, hasLength(1));
    expect(android.actions!.single.id, 'stop');
    expect(details.iOS!.categoryIdentifier, NotificationChannels.testCategory);
  });
}
