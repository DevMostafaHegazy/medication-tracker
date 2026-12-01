import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'dose_dao.g.dart';

/// Database access for taken/skipped dose records.
@DriftAccessor(tables: <Type>[DoseLogRows])
class DoseDao extends DatabaseAccessor<AppDatabase> with _$DoseDaoMixin {
  DoseDao(super.db);

  Stream<List<DoseLogRow>> watchBetween(DateTime start, DateTime end) {
    return (select(doseLogRows)
          ..where(
            (t) =>
                t.scheduledAt.isBiggerOrEqualValue(start) &
                t.scheduledAt.isSmallerOrEqualValue(end),
          )
          ..orderBy(<OrderClauseGenerator<$DoseLogRowsTable>>[
            (t) => OrderingTerm.asc(t.scheduledAt),
          ]))
        .watch();
  }

  Future<List<DoseLogRow>> between(DateTime start, DateTime end) {
    return (select(doseLogRows)
          ..where(
            (t) =>
                t.scheduledAt.isBiggerOrEqualValue(start) &
                t.scheduledAt.isSmallerOrEqualValue(end),
          )
          ..orderBy(<OrderClauseGenerator<$DoseLogRowsTable>>[
            (t) => OrderingTerm.asc(t.scheduledAt),
          ]))
        .get();
  }

  Future<DoseLogRow?> find(int medicationId, DateTime scheduledAt) {
    return (select(doseLogRows)..where(
          (t) =>
              t.medicationId.equals(medicationId) &
              t.scheduledAt.equals(scheduledAt),
        ))
        .getSingleOrNull();
  }

  Future<int> insertLog(DoseLogRowsCompanion row) {
    return into(doseLogRows).insert(row, mode: InsertMode.insertOrIgnore);
  }

  Future<void> setStockDecremented(
    int medicationId,
    DateTime scheduledAt,
  ) async {
    await (update(doseLogRows)..where(
          (t) =>
              t.medicationId.equals(medicationId) &
              t.scheduledAt.equals(scheduledAt),
        ))
        .write(const DoseLogRowsCompanion(stockDecremented: Value<bool>(true)));
  }

  Future<int> deleteLog(int medicationId, DateTime scheduledAt) {
    return (delete(doseLogRows)..where(
          (t) =>
              t.medicationId.equals(medicationId) &
              t.scheduledAt.equals(scheduledAt),
        ))
        .go();
  }

  Future<List<DoseLogRow>> forMedication(int medicationId) {
    return (select(
      doseLogRows,
    )..where((t) => t.medicationId.equals(medicationId))).get();
  }
}
