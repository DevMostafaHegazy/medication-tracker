import 'package:drift/drift.dart';

import '../../domain/entities/doctor.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../database/app_database.dart';
import '../database/daos/doctor_dao.dart';

/// Drift-backed implementation of [DoctorRepository].
class DoctorRepositoryImpl implements DoctorRepository {
  DoctorRepositoryImpl(AppDatabase db) : _dao = db.doctorDao;

  final DoctorDao _dao;

  @override
  Stream<List<Doctor>> watchAll() {
    return _dao.watchAll().map(
      (List<DoctorRow> rows) => rows.map(_toDomain).toList(growable: false),
    );
  }

  @override
  Future<List<Doctor>> getAll() async {
    final List<DoctorRow> rows = await _dao.all();
    return rows.map(_toDomain).toList(growable: false);
  }

  @override
  Future<Doctor?> getById(int id) async {
    final DoctorRow? row = await _dao.byId(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> save(Doctor doctor) async {
    final DoctorRowsCompanion row = DoctorRowsCompanion(
      name: Value<String>(doctor.name.trim()),
      specialty: Value<String>(doctor.specialty.trim()),
      clinic: Value<String>(doctor.clinic.trim()),
      phone: Value<String>(doctor.phone.trim()),
      address: Value<String>(doctor.address.trim()),
      notes: Value<String>(doctor.notes.trim()),
      createdAt: Value<DateTime>(doctor.createdAt),
    );
    if (doctor.id == null) {
      return _dao.insert(row);
    }
    await _dao.updateDoctor(doctor.id!, row);
    return doctor.id!;
  }

  @override
  Future<void> delete(int id) async {
    if (await _dao.visitCount(id) > 0) {
      throw const DoctorInUseException();
    }
    await _dao.deleteDoctor(id);
  }

  Doctor _toDomain(DoctorRow row) {
    return Doctor(
      id: row.id,
      name: row.name,
      specialty: row.specialty,
      clinic: row.clinic,
      phone: row.phone,
      address: row.address,
      notes: row.notes,
      createdAt: row.createdAt,
    );
  }
}
