import 'dart:math' as math;

import '../../data/database/app_database.dart';
import '../../data/repositories/medication_repository.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/medication_repository.dart';
import '../../domain/usecases/dose_schedule_builder.dart';
import '../../domain/usecases/taper_phase_resolver.dart';
import '../l10n/l10n.dart';
import '../settings/app_settings.dart';
import 'notification_payload.dart';
import 'notification_permissions_service.dart';
import 'notification_service.dart';
import 'notification_show_actions.dart';
import '../utils/app_date_format.dart';

/// Sends a single low-supply alert when a tracked medication crosses the
/// roughly-three-days threshold.
class RefillReminderService {
  RefillReminderService(this._db, this._settings);

  final AppDatabase _db;
  final AppSettings _settings;

  Future<void> check() async {
    final AppLocalizations l10n = lookupAppLocalizations(_settings.locale);
    final NotificationPermissionStatus permissions =
        await NotificationPermissionService.instance.status();
    if (!permissions.notificationsAllowed) return;
    final MedicationRepository repo = MedicationRepositoryImpl(_db);
    final List<Medication> medications = await repo.getAll();
    final DateTime now = DateTime.now();
    for (final Medication medication in medications) {
      final int? remaining = medication.pillsRemaining;
      if (remaining == null ||
          medication.refillAlerted ||
          medication.status != MedicationStatus.active ||
          TaperPhaseResolver.phaseAt(medication, now) == null) {
        continue;
      }
      final double daily = _averageDailyDoses(medication, now);
      if (daily <= 0) continue;
      final int threshold = math.max(1, (daily * 3).ceil());
      if (remaining > threshold) continue;
      final int days = math.max(1, (remaining / daily).ceil());
      final String title = _settings.hideNotificationNames
          ? l10n.notificationRefillPrivacyTitle
          : l10n.notificationRefillTitle(medication.name);
      final String body = _settings.hideNotificationNames
          ? l10n.notificationRefillPrivacyBody
          : days <= 1
          ? l10n.refillOneDay
          : l10n.notificationRefillBody(
              AppDate.number(_settings.locale.languageCode).format(days),
            );
      await NotificationService.instance.showRefill(
        id: NotificationPayload.refillId(medication.id!),
        title: title,
        body: body,
        l10n: l10n,
      );
      await repo.setRefillAlerted(medication.id!, true);
    }
  }

  double _averageDailyDoses(Medication medication, DateTime now) {
    final DateTime start = DateTime(now.year, now.month, now.day);
    final int count = DoseScheduleBuilder.slotsBetween(
      <Medication>[medication],
      start,
      start.add(const Duration(days: 6)),
    ).length;
    return count / 7;
  }
}
