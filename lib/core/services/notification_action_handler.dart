import 'dart:async';
import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/database/app_database.dart';
import '../../data/repositories/dose_repository.dart';
import '../../data/repositories/medication_repository.dart';
import '../../domain/entities/dose.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/medication_repository.dart';
import '../l10n/l10n.dart';
import '../settings/app_settings.dart';
import '../utils/app_date_format.dart';
import '../utils/localized_values.dart';
import 'alert_ids.dart';
import 'home_widget_service.dart';
import 'notification_channels.dart';
import 'notification_payload.dart';
import 'notification_scheduler.dart';
import 'notification_service.dart';

/// Entry point for notification actions that must not open the UI.
@pragma('vm:entry-point')
Future<void> notificationActionBackground(NotificationResponse response) async {
  try {
    await handleNotificationAction(response);
  } on Exception {
    // Background actions cannot show an error; the prior DB state is retained.
  }
}

/// Shared action handling for background and foreground isolates.
Future<void> handleNotificationAction(NotificationResponse response) async {
  final String? action = response.actionId;
  if (action == null) return;
  DartPluginRegistrant.ensureInitialized();
  if (action == 'stop') {
    await NotificationService.instance.plugin.cancel(
      id: NotificationPayload.testId,
    );
    return;
  }
  final DosePayload? payload = NotificationPayload.parseDose(response.payload);
  if (payload == null) return;
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final SettingsStore store = SettingsStore(prefs);
  final AppSettings settings = store.read();
  final AppLocalizations l10n = lookupAppLocalizations(settings.locale);
  await NotificationService.instance.prepareBackground(l10n: l10n);
  AppDatabase? database;
  try {
    database = await openAppDatabase(background: true);
    final MedicationRepository medicationRepository = MedicationRepositoryImpl(
      database,
    );
    final Medication? medication = await medicationRepository.getById(
      payload.medicationId,
    );
    await _cancelFor(payload);
    if (medication == null) return;

    if (action == 'snooze') {
      final DateTime at = DateTime.now().add(const Duration(minutes: 10));
      final String time = AppDate.date(
        'jm',
        settings.locale.languageCode,
      ).format(at);
      final String dose = isolateLtr(
        '${_number(payload.dose)} ${payload.unit}',
      );
      final String title = settings.hideNotificationNames
          ? l10n.notificationPrivacyTitle
          : l10n.notificationTitle(medication.name);
      final String body = settings.hideNotificationNames
          ? l10n.notificationPrivacyBody
          : l10n.notificationBody(dose, time);
      await NotificationService.instance.scheduleDose(
        id: snoozeAlertId(payload.doseKey),
        at: at,
        title: title,
        body: body,
        payload: NotificationPayload.dose(
          medicationId: payload.medicationId,
          scheduledAt: payload.scheduledAt,
          dose: payload.dose,
          unit: payload.unit,
          phaseIndex: payload.phaseIndex ?? 0,
          baseId: payload.baseId,
        ),
        l10n: l10n,
        hideName: settings.hideNotificationNames,
        channelId: NotificationChannels.dose(
          settings.alertSound,
          settings.alertVibrate,
        ),
        sound: settings.alertSound,
        persistent: settings.alertKeepRinging,
        insistent: settings.alertKeepRinging,
        vibrate: settings.alertVibrate,
        timeoutAfter: null,
        doseKey: payload.doseKey,
      );
      return;
    }

    if (action != 'taken' && action != 'skip') return;
    final DoseStatus status = action == 'taken'
        ? DoseStatus.taken
        : DoseStatus.skipped;
    await DoseRepositoryImpl(database).record(
      medication: medication,
      scheduledAt: payload.scheduledAt,
      status: status,
      dose: payload.dose,
      unit: payload.unit,
      phaseIndex: payload.phaseIndex,
      actedAt: DateTime.now(),
    );
    await NotificationScheduler(
      database,
      settings,
    ).sync(checkRefills: status == DoseStatus.taken);
    await HomeWidgetService.update(database, settings);
  } finally {
    await database?.close();
  }
}

/// A body tap opens the app but leaves the dose pending. It must still stop
/// the insistent sound and remove the follow-up chain.
Future<void> handleNotificationTap(NotificationResponse response) async {
  final DosePayload? payload = NotificationPayload.parseDose(response.payload);
  if (payload == null) return;
  await _cancelFor(payload);
}

Future<void> _cancelFor(DosePayload payload) async {
  try {
    await NotificationService.instance.cancelDoseAlerts(payload.doseKey);
  } on Exception {
    // The database action remains authoritative if the platform call fails.
  }
  try {
    await NotificationService.instance.cancelDose(payload.baseId);
  } on Exception {
    // Old notifications from previous builds use the legacy ids.
  }
}

String _number(double value) {
  return value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toStringAsFixed(1);
}

/// Wraps the async action handler in the void callback signature on mobile.
@pragma('vm:entry-point')
void notificationActionBackgroundEntry(NotificationResponse response) {
  notificationActionBackground(response);
}

/// Foreground tap/action callback. Actions never open the UI; a body tap
/// cancels that dose's alert chain but keeps the dose pending.
void notificationActionForeground(NotificationResponse response) {
  if (response.actionId != null) {
    notificationActionBackground(response);
  } else {
    unawaited(handleNotificationTap(response));
  }
}
