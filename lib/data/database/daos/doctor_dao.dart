import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'doctor_dao.g.dart';

/// Database access for doctors.
@DriftAccessor(tables: <Type>[DoctorRows, VisitRows])
class DoctorDao extends DatabaseAccessor<AppDatabase> with _$DoctorDaoMixin {
  DoctorDao(super.db);

  Stream<List<DoctorRow>> watchAll() {
    return (select(doctorRows)
          ..orderBy(<OrderClauseGenerator<$DoctorRowsTable>>[
            (t) => OrderingTerm.asc(t.name),
          ]))
        .watch();
  }

  Future<List<DoctorRow>> all() {
    return (select(doctorRows)
          ..orderBy(<OrderClauseGenerator<$DoctorRowsTable>>[
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();
  }

  Future<DoctorRow?> byId(int id) {
    return (select(
      doctorRows,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insert(DoctorRowsCompanion row) {
    return into(doctorRows).insert(row);
  }

  Future<void> updateDoctor(int id, DoctorRowsCompanion row) {
    return (update(doctorRows)..where((t) => t.id.equals(id))).write(row);
  }

  Future<int> visitCount(int id) async {
    final count = countAll();
    final query = selectOnly(visitRows)
      ..addColumns(<Expression<Object>>[count])
      ..where(visitRows.doctorId.equals(id));
    final TypedResult row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  Future<void> deleteDoctor(int id) {
    return (delete(doctorRows)..where((t) => t.id.equals(id))).go();
  }
}
