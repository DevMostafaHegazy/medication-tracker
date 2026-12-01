import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medication_tracker/core/providers/app_providers.dart';
import 'package:medication_tracker/core/providers/sync_service.dart';
import 'package:medication_tracker/core/services/notification_permissions_service.dart';
import 'package:medication_tracker/core/settings/app_settings.dart';
import 'package:medication_tracker/core/time/clock.dart';
import 'package:medication_tracker/data/database/app_database.dart';
import 'package:medication_tracker/data/repositories/doctor_repository.dart';
import 'package:medication_tracker/data/repositories/dose_repository.dart';
import 'package:medication_tracker/data/repositories/medication_repository.dart';
import 'package:medication_tracker/data/repositories/visit_repository.dart';
import 'package:medication_tracker/domain/entities/doctor.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/domain/entities/visit.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The single clock used by every promo screenshot.
final DateTime promoFixedNow = DateTime(2026, 11, 30, 7, 45);

/// Realistic, clearly fictional demo data for the screenshots.
class PromoSeed {
  PromoSeed._();

  static Future<PromoFixture> create({String language = 'en'}) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      PrefsKeys.theme: 'dark',
      PrefsKeys.language: language,
      PrefsKeys.largeText: false,
      PrefsKeys.appLock: false,
      PrefsKeys.hideNotificationNames: false,
      PrefsKeys.reduceTransparency: false,
      PrefsKeys.glassQuality: 'full',
      PrefsKeys.animations: 'full',
      PrefsKeys.maxRefreshRate: 'auto',
      PrefsKeys.disclaimerAccepted: true,
      PrefsKeys.noticeVersion: kNoticeVersion,
      PrefsKeys.noticeAcceptedAt: DateTime(2026, 1, 2).toIso8601String(),
      PrefsKeys.sheetHintShown: true,
      PrefsKeys.alertSound: 'polite',
      PrefsKeys.alertKeepRinging: true,
      PrefsKeys.alertVibrate: true,
    });
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final SettingsStore settingsStore = SettingsStore(preferences);
    final AppDatabase database = AppDatabase(NativeDatabase.memory());
    await database.customSelect('SELECT 1').get();

    final DoctorRepositoryImpl doctors = DoctorRepositoryImpl(database);
    final VisitRepositoryImpl visits = VisitRepositoryImpl(database);
    final MedicationRepositoryImpl medications = MedicationRepositoryImpl(
      database,
    );
    final DoseRepositoryImpl doses = DoseRepositoryImpl(database);

    final DateTime created = DateTime(2026, 10, 1);
    final int ahmedId = await doctors.save(
      Doctor(
        name: 'Dr. Ahmed Samir',
        specialty: 'Internal medicine',
        clinic: 'Nile Medical Center',
        phone: '0100 000 0000',
        createdAt: created,
      ),
    );
    final int nourId = await doctors.save(
      Doctor(
        name: 'Dr. Nour Hassan',
        specialty: 'Endocrinology',
        clinic: 'Nile Medical Center',
        phone: '0100 000 0001',
        createdAt: created,
      ),
    );
    final int monaId = await doctors.save(
      Doctor(
        name: 'Dr. Mona Khaled',
        specialty: 'Dermatology',
        phone: '0100 000 0002',
        createdAt: created,
      ),
    );

    Future<int> visit(int doctorId, DateTime date, String reason) {
      return visits.save(
        Visit(
          doctorId: doctorId,
          date: date,
          reason: reason,
          createdAt: created,
        ),
      );
    }

    await visit(ahmedId, DateTime(2026, 11, 10), 'Blood pressure follow-up');
    final int nourTaperVisit = await visit(
      nourId,
      DateTime(2026, 11, 18),
      'Taper plan review',
    );
    await visit(monaId, DateTime(2026, 11, 21), 'Skin check');
    await visit(ahmedId, DateTime(2026, 11, 24), 'Medication review');
    await visit(nourId, DateTime(2026, 11, 27), 'Thyroid follow-up');

    final int prednisoloneId = await medications.save(
      Medication(
        name: 'Prednisolone',
        startDate: DateTime(2026, 11, 23),
        endDate: DateTime(2026, 12, 12),
        status: MedicationStatus.active,
        scheduleType: MedicationScheduleType.fixed,
        times: const <int>[8 * 60],
        pillsRemaining: 20,
        accentIndex: 0,
        notes: 'after food',
        visitId: nourTaperVisit,
        phases: const <MedicationPhase>[
          MedicationPhase(dose: 40, unit: 'mg', durationDays: 5),
          MedicationPhase(dose: 30, unit: 'mg', durationDays: 5),
          MedicationPhase(dose: 20, unit: 'mg', durationDays: 5),
          MedicationPhase(dose: 10, unit: 'mg', durationDays: 5),
        ],
        createdAt: DateTime(2026, 11, 18),
        updatedAt: DateTime(2026, 11, 18),
      ),
    );

    final int omeprazoleId = await medications.save(
      Medication(
        name: 'Omeprazole',
        startDate: DateTime(2026, 11, 5),
        status: MedicationStatus.active,
        scheduleType: MedicationScheduleType.fixed,
        times: const <int>[7 * 60 + 30],
        pillsRemaining: 24,
        accentIndex: 4,
        notes: 'before food',
        phases: const <MedicationPhase>[
          MedicationPhase(dose: 20, unit: 'mg', durationDays: null),
        ],
        createdAt: DateTime(2026, 11, 5),
        updatedAt: DateTime(2026, 11, 5),
      ),
    );

    await medications.save(
      Medication(
        name: 'Vitamin D',
        startDate: DateTime(2026, 10, 1),
        status: MedicationStatus.active,
        scheduleType: MedicationScheduleType.fixed,
        times: const <int>[14 * 60],
        pillsRemaining: 40,
        accentIndex: 1,
        notes: 'with lunch',
        phases: const <MedicationPhase>[
          MedicationPhase(dose: 1, unit: 'capsule', durationDays: null),
        ],
        createdAt: DateTime(2026, 10, 1),
        updatedAt: DateTime(2026, 10, 1),
      ),
    );

    await medications.save(
      Medication(
        name: 'Magnesium',
        startDate: DateTime(2026, 10, 15),
        status: MedicationStatus.active,
        scheduleType: MedicationScheduleType.fixed,
        times: const <int>[21 * 60],
        pillsRemaining: 60,
        accentIndex: 3,
        phases: const <MedicationPhase>[
          MedicationPhase(dose: 1, unit: 'tablet', durationDays: null),
        ],
        createdAt: DateTime(2026, 10, 15),
        updatedAt: DateTime(2026, 10, 15),
      ),
    );

    final Medication omeprazole = (await medications.getById(omeprazoleId))!;
    await doses.record(
      medication: omeprazole,
      scheduledAt: DateTime(2026, 11, 30, 7, 30),
      status: DoseStatus.taken,
      dose: 20,
      unit: 'mg',
      phaseIndex: 0,
      actedAt: DateTime(2026, 11, 30, 7, 32),
    );

    return PromoFixture(
      database: database,
      settingsStore: settingsStore,
      prednisoloneId: prednisoloneId,
    );
  }
}

class PromoFixture {
  const PromoFixture({
    required this.database,
    required this.settingsStore,
    required this.prednisoloneId,
  });

  final AppDatabase database;
  final SettingsStore settingsStore;
  final int prednisoloneId;

  Widget scope({required Widget child, required DateTime Function() clock}) {
    return ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(database),
        settingsStoreProvider.overrideWithValue(settingsStore),
        syncServiceProvider.overrideWith(
          (Ref ref) => PromoNoopSyncService(ref),
        ),
        clockProvider.overrideWithValue(clock),
      ],
      child: child,
    );
  }

  Future<void> dispose() => database.close();
}

/// Reminder side effects are irrelevant for a screenshot; this never touches
/// platform notification channels or asks for permissions.
class PromoNoopSyncService extends SyncService {
  PromoNoopSyncService(super.ref);

  @override
  Future<void> sync({bool checkRefills = true}) async {}

  @override
  Future<void> applyAlertSettings() async {}

  @override
  Future<NotificationPermissionStatus> requestPermissions() async {
    return const NotificationPermissionStatus(
      notificationsAllowed: true,
      exactAlarmsAllowed: true,
      supported: true,
    );
  }
}
