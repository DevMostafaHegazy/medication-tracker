// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_dao.dart';

// ignore_for_file: type=lint
mixin _$VisitDaoMixin on DatabaseAccessor<AppDatabase> {
  $VisitRowsTable get visitRows => attachedDatabase.visitRows;
  $VisitPhotoRowsTable get visitPhotoRows => attachedDatabase.visitPhotoRows;
  $MedicationRowsTable get medicationRows => attachedDatabase.medicationRows;
  VisitDaoManager get managers => VisitDaoManager(this);
}

class VisitDaoManager {
  final _$VisitDaoMixin _db;
  VisitDaoManager(this._db);
  $$VisitRowsTableTableManager get visitRows =>
      $$VisitRowsTableTableManager(_db.attachedDatabase, _db.visitRows);
  $$VisitPhotoRowsTableTableManager get visitPhotoRows =>
      $$VisitPhotoRowsTableTableManager(
        _db.attachedDatabase,
        _db.visitPhotoRows,
      );
  $$MedicationRowsTableTableManager get medicationRows =>
      $$MedicationRowsTableTableManager(
        _db.attachedDatabase,
        _db.medicationRows,
      );
}
