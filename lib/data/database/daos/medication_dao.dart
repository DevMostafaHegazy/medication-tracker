import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'medication_dao.g.dart';

/// Database access for medications and their ordered taper phases.
@DriftAccessor(tables: <Type>[MedicationRows, PhaseRows, DoseLogRows])
class MedicationDao extends DatabaseAccessor<AppDatabase>
    with _$MedicationDaoMixin {
  MedicationDao(super.db);

  Stream<List<MedicationRow>> watchMedications() {
    return (select(medicationRows)
          ..orderBy(<OrderClauseGenerator<$MedicationRowsTable>>[
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .watch();
  }

  Stream<List<PhaseRow>> watchPhases() {
    return (select(phaseRows)..orderBy(<OrderClauseGenerator<$PhaseRowsTable>>[
          (t) => OrderingTerm.asc(t.medicationId),
          (t) => OrderingTerm.asc(t.position),
        ]))
        .watch();
  }

  Future<List<MedicationRow>> allMedications() {
    return (select(medicationRows)
          ..orderBy(<OrderClauseGenerator<$MedicationRowsTable>>[
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .get();
  }

  Future<List<PhaseRow>> phasesFor(int medicationId) {
    return (select(phaseRows)
          ..where((t) => t.medicationId.equals(medicationId))
          ..orderBy(<OrderClauseGenerator<$PhaseRowsTable>>[
            (t) => OrderingTerm.asc(t.position),
          ]))
        .get();
  }

  Future<List<PhaseRow>> allPhases() {
    return (select(phaseRows)..orderBy(<OrderClauseGenerator<$PhaseRowsTable>>[
          (t) => OrderingTerm.asc(t.medicationId),
          (t) => OrderingTerm.asc(t.position),
        ]))
        .get();
  }

  Future<MedicationRow?> medicationById(int id) {
    return (select(
      medicationRows,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertMedication(MedicationRowsCompanion row) {
    return into(medicationRows).insert(row);
  }

  Future<void> updateMedication(int id, MedicationRowsCompanion row) {
    return (update(medicationRows)..where((t) => t.id.equals(id))).write(row);
  }

  Future<void> deleteMedication(int id) async {
    await transaction(() async {
      await (delete(doseLogRows)..where((t) => t.medicationId.equals(id))).go();
      await (delete(phaseRows)..where((t) => t.medicationId.equals(id))).go();
      await (delete(medicationRows)..where((t) => t.id.equals(id))).go();
    });
  }

  Future<void> replacePhases(
    int medicationId,
    List<PhaseRowsCompanion> phases,
  ) async {
    await (delete(
      phaseRows,
    )..where((t) => t.medicationId.equals(medicationId))).go();
    for (final PhaseRowsCompanion phase in phases) {
      await into(phaseRows).insert(phase);
    }
  }

  Future<void> setStatus(
    int id,
    String status,
    DateTime? changedAt,
    DateTime updatedAt,
  ) {
    return (update(medicationRows)..where((t) => t.id.equals(id))).write(
      MedicationRowsCompanion(
        status: Value<String>(status),
        statusChangedAt: Value<DateTime?>(changedAt),
        updatedAt: Value<DateTime>(updatedAt),
      ),
    );
  }

  /// Returns true only when a tracked pill was actually decremented.
  Future<bool> decrementPill(int id) async {
    final MedicationRow? row = await medicationById(id);
    if (row == null) return false;
    final int? remaining = row.pillsRemaining;
    if (remaining == null || remaining <= 0) return false;
    await (update(medicationRows)..where((t) => t.id.equals(id))).write(
      MedicationRowsCompanion(
        pillsRemaining: Value<int>(remaining - 1),
        updatedAt: Value<DateTime>(DateTime.now()),
      ),
    );
    return true;
  }

  Future<void> incrementPill(int id) async {
    final MedicationRow? row = await medicationById(id);
    if (row == null) return;
    final int? remaining = row.pillsRemaining;
    if (remaining == null) return;
    await (update(medicationRows)..where((t) => t.id.equals(id))).write(
      MedicationRowsCompanion(
        pillsRemaining: Value<int>(remaining + 1),
        updatedAt: Value<DateTime>(DateTime.now()),
      ),
    );
  }

  Future<void> setRefillAlerted(int id, bool alerted) {
    return (update(medicationRows)..where((t) => t.id.equals(id))).write(
      MedicationRowsCompanion(refillAlerted: Value<bool>(alerted)),
    );
  }

  Future<void> clearVisitLink(int visitId) {
    return (update(medicationRows)..where((t) => t.visitId.equals(visitId)))
        .write(const MedicationRowsCompanion(visitId: Value<int?>(null)));
  }

  Future<List<MedicationRow>> medicationsForVisit(int visitId) {
    return (select(
      medicationRows,
    )..where((t) => t.visitId.equals(visitId))).get();
  }
}
