import 'package:drift/drift.dart';

import '../../domain/entities/dose.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/dose_repository.dart';
import '../database/app_database.dart';
import '../database/daos/dose_dao.dart';
import '../database/daos/medication_dao.dart';
import 'app_mappers.dart';

/// Drift-backed implementation that keeps dose writes and pill counts atomic.
class DoseRepositoryImpl implements DoseRepository {
  DoseRepositoryImpl(this._db)
    : _doseDao = _db.doseDao,
      _medicationDao = _db.medicationDao;

  final AppDatabase _db;
  final DoseDao _doseDao;
  final MedicationDao _medicationDao;

  @override
  Stream<List<DoseLog>> watchBetween(DateTime start, DateTime end) {
    return _doseDao
        .watchBetween(start, end)
        .map(
          (List<DoseLogRow> rows) =>
              rows.map(AppMappers.doseLog).toList(growable: false),
        );
  }

  @override
  Future<List<DoseLog>> between(DateTime start, DateTime end) async {
    final List<DoseLogRow> rows = await _doseDao.between(start, end);
    return rows.map(AppMappers.doseLog).toList(growable: false);
  }

  @override
  Future<DoseLog?> find(int medicationId, DateTime scheduledAt) async {
    final DoseLogRow? row = await _doseDao.find(medicationId, scheduledAt);
    return row == null ? null : AppMappers.doseLog(row);
  }

  @override
  Future<DoseLog?> record({
    required Medication medication,
    required DateTime scheduledAt,
    required DoseStatus status,
    required double dose,
    required String unit,
    int? phaseIndex,
    DateTime? actedAt,
  }) async {
    final int? medicationId = medication.id;
    if (medicationId == null) return null;
    return _db.transaction(() async {
      final DoseLogRow? existing = await _doseDao.find(
        medicationId,
        scheduledAt,
      );
      if (existing != null) return AppMappers.doseLog(existing);
      final DateTime actionTime = actedAt ?? DateTime.now();
      final int inserted = await _doseDao.insertLog(
        DoseLogRowsCompanion(
          medicationId: Value<int>(medicationId),
          scheduledAt: Value<DateTime>(scheduledAt),
          status: Value<String>(status.name),
          takenAt: Value<DateTime?>(actionTime),
          dose: Value<double>(dose),
          unit: Value<String>(unit),
          phaseIndex: Value<int?>(phaseIndex),
          stockDecremented: const Value<bool>(false),
        ),
      );
      if (inserted == 0) {
        final DoseLogRow? raced = await _doseDao.find(
          medicationId,
          scheduledAt,
        );
        return raced == null ? null : AppMappers.doseLog(raced);
      }
      bool stockDecremented = false;
      if (status == DoseStatus.taken) {
        stockDecremented = await _medicationDao.decrementPill(medicationId);
        if (stockDecremented) {
          await _doseDao.setStockDecremented(medicationId, scheduledAt);
        }
      }
      return DoseLog(
        id: inserted,
        medicationId: medicationId,
        scheduledAt: scheduledAt,
        status: status,
        takenAt: actionTime,
        dose: dose,
        unit: unit,
        phaseIndex: phaseIndex,
        stockDecremented: stockDecremented,
      );
    });
  }

  @override
  Future<DoseLog?> undo({
    required int medicationId,
    required DateTime scheduledAt,
  }) {
    return _db.transaction(() async {
      final DoseLogRow? row = await _doseDao.find(medicationId, scheduledAt);
      if (row == null) return null;
      final int removed = await _doseDao.deleteLog(medicationId, scheduledAt);
      if (removed > 0 && row.stockDecremented) {
        await _medicationDao.incrementPill(medicationId);
      }
      return AppMappers.doseLog(row);
    });
  }
}
