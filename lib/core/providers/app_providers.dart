import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/database/app_database.dart';
import '../../data/repositories/doctor_repository.dart';
import '../../data/repositories/dose_repository.dart';
import '../../data/repositories/medication_repository.dart';
import '../../data/repositories/visit_repository.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../../domain/repositories/dose_repository.dart';
import '../../domain/repositories/medication_repository.dart';
import '../../domain/repositories/visit_repository.dart';
import '../services/auth_service.dart';
import '../services/image_storage_service.dart';
import '../services/phone_service.dart';
import '../settings/app_settings.dart';

part 'app_providers.g.dart';

/// Overridden in `main` with the opened database connection.
@Riverpod(keepAlive: true)
AppDatabase database(Ref ref) {
  throw StateError('The database provider must be overridden at startup.');
}

/// Overridden in `main` with loaded preferences.
@Riverpod(keepAlive: true)
SettingsStore settingsStore(Ref ref) {
  throw StateError('The settings store must be overridden at startup.');
}

@Riverpod(keepAlive: true)
MedicationRepository medicationRepository(Ref ref) {
  return MedicationRepositoryImpl(ref.watch(databaseProvider));
}

@Riverpod(keepAlive: true)
DoseRepository doseRepository(Ref ref) {
  return DoseRepositoryImpl(ref.watch(databaseProvider));
}

@Riverpod(keepAlive: true)
DoctorRepository doctorRepository(Ref ref) {
  return DoctorRepositoryImpl(ref.watch(databaseProvider));
}

@Riverpod(keepAlive: true)
VisitRepository visitRepository(Ref ref) {
  return VisitRepositoryImpl(ref.watch(databaseProvider));
}

@Riverpod(keepAlive: true)
AuthService authService(Ref ref) => AuthService();

@Riverpod(keepAlive: true)
ImageStorageService imageStorageService(Ref ref) => ImageStorageService();

@Riverpod(keepAlive: true)
PhoneService phoneService(Ref ref) => PhoneService();
