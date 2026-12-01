// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_dao.dart';

// ignore_for_file: type=lint
mixin _$DoctorDaoMixin on DatabaseAccessor<AppDatabase> {
  $DoctorRowsTable get doctorRows => attachedDatabase.doctorRows;
  $VisitRowsTable get visitRows => attachedDatabase.visitRows;
  DoctorDaoManager get managers => DoctorDaoManager(this);
}

class DoctorDaoManager {
  final _$DoctorDaoMixin _db;
  DoctorDaoManager(this._db);
  $$DoctorRowsTableTableManager get doctorRows =>
      $$DoctorRowsTableTableManager(_db.attachedDatabase, _db.doctorRows);
  $$VisitRowsTableTableManager get visitRows =>
      $$VisitRowsTableTableManager(_db.attachedDatabase, _db.visitRows);
}
