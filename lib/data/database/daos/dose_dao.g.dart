// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dose_dao.dart';

// ignore_for_file: type=lint
mixin _$DoseDaoMixin on DatabaseAccessor<AppDatabase> {
  $DoseLogRowsTable get doseLogRows => attachedDatabase.doseLogRows;
  DoseDaoManager get managers => DoseDaoManager(this);
}

class DoseDaoManager {
  final _$DoseDaoMixin _db;
  DoseDaoManager(this._db);
  $$DoseLogRowsTableTableManager get doseLogRows =>
      $$DoseLogRowsTableTableManager(_db.attachedDatabase, _db.doseLogRows);
}
