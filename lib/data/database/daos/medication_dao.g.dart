// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_dao.dart';

// ignore_for_file: type=lint
mixin _$MedicationDaoMixin on DatabaseAccessor<AppDatabase> {
  $MedicationRowsTable get medicationRows => attachedDatabase.medicationRows;
  $PhaseRowsTable get phaseRows => attachedDatabase.phaseRows;
  $DoseLogRowsTable get doseLogRows => attachedDatabase.doseLogRows;
  MedicationDaoManager get managers => MedicationDaoManager(this);
}

class MedicationDaoManager {
  final _$MedicationDaoMixin _db;
  MedicationDaoManager(this._db);
  $$MedicationRowsTableTableManager get medicationRows =>
      $$MedicationRowsTableTableManager(
        _db.attachedDatabase,
        _db.medicationRows,
      );
  $$PhaseRowsTableTableManager get phaseRows =>
      $$PhaseRowsTableTableManager(_db.attachedDatabase, _db.phaseRows);
  $$DoseLogRowsTableTableManager get doseLogRows =>
      $$DoseLogRowsTableTableManager(_db.attachedDatabase, _db.doseLogRows);
}
