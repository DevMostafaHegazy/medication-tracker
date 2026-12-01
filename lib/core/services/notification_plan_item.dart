import '../constants/alert_sounds.dart';

/// One notification ready to be handed to the platform scheduler.
class PlannedNotification {
  const PlannedNotification._({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
    required this.payload,
    required this.isDose,
    this.channelId,
    this.sound,
    this.persistent = false,
    this.insistent = false,
    this.timeoutAfter,
    this.doseKey,
    this.slot = 0,
  });

  factory PlannedNotification.dose({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    required String payload,
    required String channelId,
    required AlertSound sound,
    required bool persistent,
    required bool insistent,
    required Duration? timeoutAfter,
    required String doseKey,
    required int slot,
  }) {
    return PlannedNotification._(
      id: id,
      at: at,
      title: title,
      body: body,
      payload: payload,
      isDose: true,
      channelId: channelId,
      sound: sound,
      persistent: persistent,
      insistent: insistent,
      timeoutAfter: timeoutAfter,
      doseKey: doseKey,
      slot: slot,
    );
  }

  factory PlannedNotification.visit({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    required String payload,
  }) {
    return PlannedNotification._(
      id: id,
      at: at,
      title: title,
      body: body,
      payload: payload,
      isDose: false,
    );
  }

  final int id;
  final DateTime at;
  final String title;
  final String body;
  final String payload;
  final bool isDose;
  final String? channelId;
  final AlertSound? sound;
  final bool persistent;
  final bool insistent;
  final Duration? timeoutAfter;
  final String? doseKey;
  final int slot;
}
