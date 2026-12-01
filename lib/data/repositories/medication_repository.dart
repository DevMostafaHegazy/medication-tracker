import 'package:drift/drift.dart';
import 'package:rxdart/rxdart.dart';

import '../../domain/entities/medication.dart';
import '../../domain/repositories/medication_repository.dart';
import '../database/app_database.dart';
import '../database/daos/medication_dao.dart';
import 'app_mappers.dart';

/// Drift-backed implementation of [MedicationRepository].
class MedicationRepositoryImpl implements MedicationRepository {
  MedicationRepositoryImpl(this._db) : _dao = _db.medicationDao;

  final AppDatabase _db;
  final MedicationDao _dao;

  @override
  Stream<List<Medication>> watchAll() {
    return Rx.combineLatest2(
      _dao.watchMedications(),
      _dao.watchPhases(),
      (List<MedicationRow> meds, List<PhaseRow> phases) => _merge(meds, phases),
    );
  }

  @override
  Future<List<Medication>> getAll() async {
    final List<MedicationRow> meds = await _dao.allMedications();
    final List<PhaseRow> phases = await _dao.allPhases();
    return _merge(meds, phases);
  }

  @override
  Future<Medication?> getById(int id) async {
    final MedicationRow? row = await _dao.medicationById(id);
    if (row == null) return null;
    final List<PhaseRow> phases = await _dao.phasesFor(id);
    return AppMappers.medication(row, phases);
  }

  @override
  Future<List<Medication>> forVisit(int visitId) async {
    final List<MedicationRow> meds = await _dao.medicationsForVisit(visitId);
    return Future.wait(
      meds.map((MedicationRow row) async {
        return AppMappers.medication(row, await _dao.phasesFor(row.id));
      }),
    );
  }

  @override
  Future<int> save(Medication medication) async {
    return _db.transaction(() async {
      final DateTime now = DateTime.now();
      final MedicationRowsCompanion row = MedicationRowsCompanion(
        name: Value<String>(medication.name.trim()),
        startDate: Value<DateTime>(
          DateTime(
            medication.startDate.year,
            medication.startDate.month,
            medication.startDate.day,
          ),
        ),
        endDate: Value<DateTime?>(medication.endDate),
        status: Value<String>(medication.status.name),
        statusChangedAt: Value<DateTime?>(medication.statusChangedAt),
        scheduleType: Value<String>(medication.scheduleType.name),
        times: Value<String>(medication.times.join(',')),
        intervalHours: Value<int>(medication.intervalHours),
        weekdays: Value<String>(medication.weekdays.join(',')),
        pillsRemaining: Value<int?>(medication.pillsRemaining),
        accentIndex: Value<int>(medication.accentIndex),
        notes: Value<String>(medication.notes.trim()),
        visitId: Value<int?>(medication.visitId),
        refillAlerted: Value<bool>(medication.refillAlerted),
        createdAt: Value<DateTime>(medication.createdAt),
        updatedAt: Value<DateTime>(now),
      );

      int id;
      if (medication.id == null) {
        id = await _dao.insertMedication(row);
      } else {
        id = medication.id!;
        await _dao.updateMedication(id, row);
      }
      final List<PhaseRowsCompanion> phases = <PhaseRowsCompanion>[
        for (int index = 0; index < medication.phases.length; index++)
          PhaseRowsCompanion(
            medicationId: Value<int>(id),
            position: Value<int>(index),
            dose: Value<double>(medication.phases[index].dose),
            unit: Value<String>(medication.phases[index].unit.trim()),
            durationDays: Value<int?>(medication.phases[index].durationDays),
          ),
      ];
      await _dao.replacePhases(id, phases);
      return id;
    });
  }

  @override
  Future<void> setStatus(int id, MedicationStatus status) {
    final DateTime now = DateTime.now();
    return _dao.setStatus(
      id,
      status.name,
      status == MedicationStatus.active ? null : now,
      now,
    );
  }

  @override
  Future<void> setRefillAlerted(int id, bool alerted) {
    return _dao.setRefillAlerted(id, alerted);
  }

  @override
  Future<void> delete(int id) => _dao.deleteMedication(id);

  List<Medication> _merge(List<MedicationRow> meds, List<PhaseRow> phases) {
    final Map<int, List<PhaseRow>> phasesByMedication = <int, List<PhaseRow>>{};
    for (final PhaseRow phase in phases) {
      phasesByMedication.putIfAbsent(phase.medicationId, () => <PhaseRow>[])
        ..add(phase);
    }
    return meds
        .map(
          (MedicationRow row) => AppMappers.medication(
            row,
            phasesByMedication[row.id] ?? const <PhaseRow>[],
          ),
        )
        .toList();
  }
}
