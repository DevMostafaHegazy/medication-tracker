import 'package:flutter/foundation.dart';

import '../../data/database/app_database.dart';
import '../../data/repositories/dose_repository.dart';
import '../../data/repositories/medication_repository.dart';
import '../../domain/entities/dose.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/medication_repository.dart';
import '../../domain/usecases/dose_schedule_builder.dart';
import '../constants/alert_sounds.dart';
import '../l10n/l10n.dart';
import '../settings/app_settings.dart';
import '../utils/app_date_format.dart';
import '../utils/localized_values.dart';
import 'alert_ids.dart';
import 'notification_channels.dart';
import 'notification_payload.dart';
import 'notification_plan_item.dart';
import 'notification_service.dart';
import 'notification_visit_planner.dart';
import 'refill_reminder_service.dart';
import 'reminder_plan.dart';

/// Rolls the seven-day notification window and sends refill alerts.
class NotificationScheduler {
  NotificationScheduler(this._db, this._settings);

  final AppDatabase _db;
  final AppSettings _settings;

  static const int _windowDays = 7;
  static const int _iosLimit = 60;
  static const int _androidLimit = 300;

  Future<void> sync({bool checkRefills = false}) async {
    await _scheduleWindow();
    if (checkRefills) {
      await RefillReminderService(_db, _settings).check();
    }
  }

  Future<void> _scheduleWindow() async {
    final AppLocalizations l10n = lookupAppLocalizations(_settings.locale);
    try {
      await NotificationService.instance.configureDoseChannel(
        l10n: l10n,
        sound: _settings.alertSound,
        vibrate: _settings.alertVibrate,
      );
    } on Exception {
      // A channel failure must not block the dose records or other channels.
    }
    final MedicationRepository medicationRepo = MedicationRepositoryImpl(_db);
    final List<Medication> medications = await medicationRepo.getAll();
    final DateTime now = DateTime.now();
    final DateTime end = now.add(const Duration(days: _windowDays));
    final List<DoseLog> existingLogs = await DoseRepositoryImpl(_db)
        .between(now, end);
    final Set<String> logged = <String>{
      for (final DoseLog log in existingLogs)
        '${log.medicationId}:${log.scheduledAt.millisecondsSinceEpoch}',
    };
    final List<PlannedNotification> planned = <PlannedNotification>[];
    final TargetPlatform platform = defaultTargetPlatform;
    final AlertSound sound = _settings.alertSound;
    final String channelId = NotificationChannels.dose(
      sound,
      _settings.alertVibrate,
    );

    for (final Medication medication in medications) {
      for (
        DateTime day = DateTime(now.year, now.month, now.day);
        day.isBefore(end);
        day = day.add(const Duration(days: 1))
      ) {
        for (final DoseSlot slot in DoseScheduleBuilder.slotsForDate(
          medication,
          day,
        )) {
          if (!slot.scheduledAt.isAfter(now)) continue;
          if (logged.contains(
            '${medication.id}:${slot.scheduledAt.millisecondsSinceEpoch}',
          )) {
            continue;
          }
          final String doseKey = doseKeyFor(medication.id!, slot.scheduledAt);
          final int baseId = NotificationPayload.doseBaseId(
            medication.id!,
            slot.scheduledAt,
          );
          final List<ReminderAlert> alerts = ReminderPlan.build(
            doseAt: slot.scheduledAt,
            now: now,
            persistent: _settings.alertKeepRinging,
            platform: platform,
          );
          for (final ReminderAlert alert in alerts) {
            if (!alert.at.isAfter(now)) continue;
            planned.add(
              _doseNotification(
                slot: slot,
                alert: alert,
                doseKey: doseKey,
                baseId: baseId,
                channelId: channelId,
                sound: sound,
                l10n: l10n,
              ),
            );
          }
        }
      }
    }

    planned.addAll(
      await VisitReminderPlanner(
        _db,
        _settings,
      ).build(l10n: l10n, now: now, end: end),
    );
    final int limit = platform == TargetPlatform.iOS
        ? _iosLimit
        : _androidLimit;
    final List<PlannedNotification> selected = _prioritize(planned, limit);
    await NotificationService.instance.cancelAllScheduled();
    for (final PlannedNotification item in selected) {
      if (item.isDose) {
        await NotificationService.instance.scheduleDose(
          id: item.id,
          at: item.at,
          title: item.title,
          body: item.body,
          payload: item.payload,
          l10n: l10n,
          hideName: _settings.hideNotificationNames,
          channelId: item.channelId!,
          sound: item.sound!,
          persistent: item.persistent,
          insistent: item.insistent,
          vibrate: _settings.alertVibrate,
          timeoutAfter: item.timeoutAfter,
          doseKey: item.doseKey!,
        );
      } else {
        await NotificationService.instance.scheduleVisit(
          id: item.id,
          at: item.at,
          title: item.title,
          body: item.body,
          payload: item.payload,
          l10n: l10n,
        );
      }
    }
  }

  /// Keeps every main reminder and visit inside the platform cap, then spends
  /// remaining slots on the nearest follow-up chains.
  static List<PlannedNotification> _prioritize(
    List<PlannedNotification> planned,
    int limit,
  ) {
    int byTime(PlannedNotification a, PlannedNotification b) =>
        a.at.compareTo(b.at);
    final List<PlannedNotification> core =
        planned
            .where((PlannedNotification item) => !item.isDose || item.slot == 0)
            .toList()
          ..sort(byTime);
    final List<PlannedNotification> chains =
        planned
            .where((PlannedNotification item) => item.isDose && item.slot != 0)
            .toList()
          ..sort(byTime);
    final List<PlannedNotification> selected = core.take(limit).toList();
    final int remaining = (limit - selected.length).clamp(0, limit);
    selected.addAll(chains.take(remaining));
    selected.sort(byTime);
    return selected;
  }

  PlannedNotification _doseNotification({
    required DoseSlot slot,
    required ReminderAlert alert,
    required String doseKey,
    required int baseId,
    required String channelId,
    required AlertSound sound,
    required AppLocalizations l10n,
  }) {
    final String time = AppDate.date(
      'jm',
      _settings.locale.languageCode,
    ).format(alert.at);
    final String dose = isolateLtr('${_shortNumber(slot.dose)} ${slot.unit}');
    final bool hide = _settings.hideNotificationNames;
    final String title = hide
        ? l10n.notificationPrivacyTitle
        : alert.slot == 0
        ? l10n.notificationTitle(slot.medication.name)
        : l10n.notificationRepeatTitle(slot.medication.name);
    final String note = slot.medication.notes.trim();
    final String body = hide
        ? l10n.notificationPrivacyBody
        : note.isEmpty
        ? l10n.notificationBody(dose, time)
        : l10n.notificationBodyWithNote(dose, note, time);
    return PlannedNotification.dose(
      id: alertId(doseKey, alert.slot),
      at: alert.at,
      title: title,
      body: body,
      payload: NotificationPayload.dose(
        medicationId: slot.medication.id!,
        scheduledAt: slot.scheduledAt,
        dose: slot.dose,
        unit: slot.unit,
        phaseIndex: slot.phaseIndex,
        baseId: baseId,
      ),
      channelId: channelId,
      sound: sound,
      persistent: _settings.alertKeepRinging,
      insistent: alert.insistent,
      timeoutAfter: alert.timeoutAfter,
      doseKey: doseKey,
      slot: alert.slot,
    );
  }

  static String _shortNumber(double value) {
    if (value == value.roundToDouble()) return value.toInt().toString();
    return value.toStringAsFixed(1);
  }
}
