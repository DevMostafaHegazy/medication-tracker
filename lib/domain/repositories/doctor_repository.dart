import '../entities/doctor.dart';

/// Storage contract for doctors.
abstract interface class DoctorRepository {
  Stream<List<Doctor>> watchAll();

  Future<List<Doctor>> getAll();

  Future<Doctor?> getById(int id);

  Future<int> save(Doctor doctor);

  /// Deletes only when no visits reference the doctor.
  Future<void> delete(int id);
}

/// Thrown when deleting a doctor that still has visits.
class DoctorInUseException implements Exception {
  const DoctorInUseException();
}
