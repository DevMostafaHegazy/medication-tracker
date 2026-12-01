import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'visit_dao.g.dart';

/// Database access for visits and their local photo paths.
@DriftAccessor(tables: <Type>[VisitRows, VisitPhotoRows, MedicationRows])
class VisitDao extends DatabaseAccessor<AppDatabase> with _$VisitDaoMixin {
  VisitDao(super.db);

  Stream<List<VisitRow>> watchVisits() {
    return (select(visitRows)..orderBy(<OrderClauseGenerator<$VisitRowsTable>>[
          (t) => OrderingTerm.desc(t.date),
        ]))
        .watch();
  }

  Stream<List<VisitPhotoRow>> watchPhotos() {
    return (select(visitPhotoRows)
          ..orderBy(<OrderClauseGenerator<$VisitPhotoRowsTable>>[
            (t) => OrderingTerm.asc(t.position),
          ]))
        .watch();
  }

  Future<List<VisitRow>> allVisits() {
    return (select(visitRows)..orderBy(<OrderClauseGenerator<$VisitRowsTable>>[
          (t) => OrderingTerm.desc(t.date),
        ]))
        .get();
  }

  Future<List<VisitPhotoRow>> allPhotos() {
    return (select(visitPhotoRows)
          ..orderBy(<OrderClauseGenerator<$VisitPhotoRowsTable>>[
            (t) => OrderingTerm.asc(t.position),
          ]))
        .get();
  }

  Future<VisitRow?> visitById(int id) {
    return (select(visitRows)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<List<VisitPhotoRow>> photosFor(int visitId) {
    return (select(visitPhotoRows)
          ..where((t) => t.visitId.equals(visitId))
          ..orderBy(<OrderClauseGenerator<$VisitPhotoRowsTable>>[
            (t) => OrderingTerm.asc(t.position),
          ]))
        .get();
  }

  Future<int> insertVisit(VisitRowsCompanion row) {
    return into(visitRows).insert(row);
  }

  Future<void> updateVisit(int id, VisitRowsCompanion row) {
    return (update(visitRows)..where((t) => t.id.equals(id))).write(row);
  }

  Future<void> deletePhotosFor(int visitId) {
    return (delete(
      visitPhotoRows,
    )..where((t) => t.visitId.equals(visitId))).go();
  }

  Future<int> insertPhoto(VisitPhotoRowsCompanion row) {
    return into(visitPhotoRows).insert(row);
  }

  Future<void> deletePhoto(int id) {
    return (delete(visitPhotoRows)..where((t) => t.id.equals(id))).go();
  }

  Future<void> clearMedicationLinks(int visitId) {
    return (update(medicationRows)..where((t) => t.visitId.equals(visitId)))
        .write(const MedicationRowsCompanion(visitId: Value<int?>(null)));
  }

  Future<void> deleteVisit(int id) async {
    await transaction(() async {
      await clearMedicationLinks(id);
      await (delete(visitPhotoRows)..where((t) => t.visitId.equals(id))).go();
      await (delete(visitRows)..where((t) => t.id.equals(id))).go();
    });
  }
}
