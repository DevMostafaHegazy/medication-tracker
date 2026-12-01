import 'dart:typed_data';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../constants/alert_sounds.dart';
import '../l10n/l10n.dart';

/// Stable channel and category identifiers shared by the notification layer.
abstract final class NotificationChannels {
  /// Legacy dose channel from builds before selectable alert sounds.
  static const String doseLegacy = 'dose_reminders';
  static const String dosePrefix = 'dose_alert_';
  static const String refill = 'refill_reminders';
  static const String visit = 'visit_reminders';
  static const String category = 'medication_actions';
  static const String testCategory = 'medication_test_alert';

  /// Sound is fixed per Android channel, so the settings are part of the id.
  static String dose(AlertSound sound, bool vibrate) {
    final bool effectiveVibrate =
        vibrate || sound.kind == AlertSoundKind.vibrationOnly;
    return '$dosePrefix${sound.id}_vib${effectiveVibrate ? 1 : 0}_v1';
  }
}

/// The channel to keep and the obsolete dose channels to remove.
class DoseChannelPlan {
  const DoseChannelPlan({required this.activeId, required this.deleteIds});

  final String activeId;
  final List<String> deleteIds;

  bool get changed => deleteIds.isNotEmpty;

  static DoseChannelPlan build({
    required String activeId,
    required Iterable<String> existingIds,
  }) {
    final Set<String> stale = <String>{
      for (final String id in existingIds)
        if (id != activeId &&
            (id.startsWith(NotificationChannels.dosePrefix) ||
                id == NotificationChannels.doseLegacy))
          id,
      // Delete the legacy channel even if the platform did not list it.
      NotificationChannels.doseLegacy,
    };
    return DoseChannelPlan(
      activeId: activeId,
      deleteIds: stale.toList()..sort(),
    );
  }
}

/// The channel operations needed to rebuild dose channels, fakeable in tests.
abstract interface class NotificationChannelStore {
  Future<List<String>> existingIds();
  Future<void> create(AndroidNotificationChannel channel);
  Future<void> delete(String channelId);
}

/// Creates, deletes, and lists Android channels through the plugin.
class DoseChannelGateway implements NotificationChannelStore {
  DoseChannelGateway(this.android);

  final AndroidFlutterLocalNotificationsPlugin? android;

  @override
  Future<List<String>> existingIds() async {
    final List<AndroidNotificationChannel>? channels = await android
        ?.getNotificationChannels();
    return <String>[
      for (final AndroidNotificationChannel channel
          in channels ?? const <AndroidNotificationChannel>[])
        channel.id,
    ];
  }

  @override
  Future<void> create(AndroidNotificationChannel channel) async {
    await android?.createNotificationChannel(channel);
  }

  @override
  Future<void> delete(String channelId) async {
    await android?.deleteNotificationChannel(channelId: channelId);
  }
}

/// Creates the active dose channel and removes every obsolete one.
class DoseChannelRebuilder {
  const DoseChannelRebuilder(this.store);

  final NotificationChannelStore store;

  Future<DoseChannelPlan> rebuild({
    required AlertSound sound,
    required bool vibrate,
    required AppLocalizations l10n,
  }) async {
    final AndroidNotificationChannel channel = buildDoseChannel(
      sound: sound,
      vibrate: vibrate,
      l10n: l10n,
    );
    final DoseChannelPlan plan = DoseChannelPlan.build(
      activeId: channel.id,
      existingIds: await store.existingIds(),
    );
    await store.create(channel);
    for (final String id in plan.deleteIds) {
      await store.delete(id);
    }
    return plan;
  }
}

/// The active Android channel for the current alert settings.
AndroidNotificationChannel buildDoseChannel({
  required AlertSound sound,
  required bool vibrate,
  required AppLocalizations l10n,
}) {
  final bool effectiveVibrate =
      vibrate || sound.kind == AlertSoundKind.vibrationOnly;
  return AndroidNotificationChannel(
    NotificationChannels.dose(sound, vibrate),
    l10n.notificationChannelMedication,
    description: l10n.notificationChannelMedicationDescription,
    importance: Importance.max,
    playSound: sound.playSound,
    sound: sound.isBundled && sound.rawResource != null
        ? RawResourceAndroidNotificationSound(sound.rawResource!)
        : null,
    enableVibration: effectiveVibrate,
    vibrationPattern: effectiveVibrate
        ? Int64List.fromList(<int>[0, 600, 250, 600])
        : null,
    showBadge: false,
    audioAttributesUsage: AudioAttributesUsage.alarm,
  );
}

/// Creates or updates the localized Android channels. Dose channel rebuilding
/// is idempotent, so app start also removes legacy and stale channels.
Future<void> configureNotificationChannels(
  FlutterLocalNotificationsPlugin plugin,
  AppLocalizations l10n, {
  AlertSound sound = AlertSounds.defaultSound,
  bool vibrate = true,
}) async {
  final AndroidFlutterLocalNotificationsPlugin? android = plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();
  if (android == null) return;
  await DoseChannelRebuilder(DoseChannelGateway(android))
      .rebuild(sound: sound, vibrate: vibrate, l10n: l10n);
  await android.createNotificationChannel(
    AndroidNotificationChannel(
      NotificationChannels.refill,
      l10n.notificationChannelRefill,
      description: l10n.notificationChannelRefillDescription,
      importance: Importance.high,
      showBadge: false,
    ),
  );
  await android.createNotificationChannel(
    AndroidNotificationChannel(
      NotificationChannels.visit,
      l10n.notificationChannelVisit,
      description: l10n.notificationChannelVisitDescription,
      importance: Importance.high,
      showBadge: false,
    ),
  );
}
