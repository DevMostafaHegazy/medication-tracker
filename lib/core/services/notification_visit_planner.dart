import '../../data/database/app_database.dart';
import '../../data/repositories/doctor_repository.dart';
import '../../data/repositories/visit_repository.dart';
import '../../domain/entities/doctor.dart';
import '../../domain/entities/visit.dart';
import '../l10n/l10n.dart';
import '../settings/app_settings.dart';
import 'notification_payload.dart';
import 'notification_plan_item.dart';

/// Builds visit reminders independently from the dose window.
class VisitReminderPlanner {
  const VisitReminderPlanner(this._db, this._settings);

  final AppDatabase _db;
  final AppSettings _settings;

  Future<List<PlannedNotification>> build({
    required AppLocalizations l10n,
    required DateTime now,
    required DateTime end,
  }) async {
    final List<Visit> visits = await VisitRepositoryImpl(_db).getAll();
    final List<Doctor> doctors = await DoctorRepositoryImpl(_db).getAll();
    final Map<int, String> names = <int, String>{
      for (final Doctor doctor in doctors) doctor.id!: doctor.name,
    };
    final List<PlannedNotification> reminders = <PlannedNotification>[];
    for (final Visit visit in visits) {
      final DateTime? next = visit.nextVisitDate;
      if (next == null) continue;
      final DateTime visitDay = DateTime(next.year, next.month, next.day);
      final DateTime reminderAt = visitDay
          .subtract(const Duration(days: 1))
          .add(const Duration(hours: 9));
      if (reminderAt.isBefore(now) || reminderAt.isAfter(end)) continue;
      final String? doctorName = names[visit.doctorId];
      reminders.add(
        PlannedNotification.visit(
          id: NotificationPayload.visitId(visit.id!, visitDay),
          at: reminderAt,
          title: l10n.notificationVisitTitle,
          body: _settings.hideNotificationNames
              ? l10n.notificationVisitBodyNoDoctor
              : doctorName == null
              ? l10n.notificationVisitBodyNoDoctor
              : l10n.notificationVisitBody(doctorName),
          payload: NotificationPayload.visit(
            visitId: visit.id!,
            date: visitDay,
          ),
        ),
      );
    }
    return reminders;
  }
}
