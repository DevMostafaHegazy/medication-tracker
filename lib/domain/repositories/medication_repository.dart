import '../entities/medication.dart';

/// Storage contract for medications and taper phases.
abstract interface class MedicationRepository {
  Stream<List<Medication>> watchAll();

  Future<List<Medication>> getAll();

  Future<Medication?> getById(int id);

  Future<List<Medication>> forVisit(int visitId);

  Future<int> save(Medication medication);

  Future<void> setStatus(int id, MedicationStatus status);

  Future<void> setRefillAlerted(int id, bool alerted);

  Future<void> delete(int id);
}
