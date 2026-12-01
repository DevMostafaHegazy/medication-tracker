import '../entities/visit.dart';

/// Storage contract for visits and prescription photos.
abstract interface class VisitRepository {
  Stream<List<Visit>> watchAll();

  Future<List<Visit>> getAll();

  Future<Visit?> getById(int id);

  /// Inserts or updates a visit and synchronizes photo rows.
  Future<int> save(Visit visit);

  Future<void> delete(int id);
}
