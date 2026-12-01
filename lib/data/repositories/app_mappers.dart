import '../../domain/entities/doctor.dart';
import '../../domain/entities/dose.dart';
import '../../domain/entities/medication.dart';
import '../../domain/entities/visit.dart';
import '../database/app_database.dart';

/// Conversion between domain entities and Drift-generated rows.
abstract final class AppMappers {
  static Medication medication(MedicationRow row, List<PhaseRow> phaseRows) {
    return Medication(
      id: row.id,
      name: row.name,
      startDate: row.startDate,
      endDate: row.endDate,
      status: _enumByName(
        MedicationStatus.values,
        row.status,
        MedicationStatus.active,
      ),
      statusChangedAt: row.statusChangedAt,
      scheduleType: _enumByName(
        MedicationScheduleType.values,
        row.scheduleType,
        MedicationScheduleType.fixed,
      ),
      times: _intList(row.times),
      intervalHours: row.intervalHours,
      weekdays: _intList(row.weekdays).toSet(),
      pillsRemaining: row.pillsRemaining,
      accentIndex: row.accentIndex,
      notes: row.notes,
      visitId: row.visitId,
      refillAlerted: row.refillAlerted,
      phases: phaseRows
          .map(
            (PhaseRow phase) => MedicationPhase(
              id: phase.id,
              dose: phase.dose,
              unit: phase.unit,
              durationDays: phase.durationDays,
            ),
          )
          .toList(),
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  static DoseLog doseLog(DoseLogRow row) {
    return DoseLog(
      id: row.id,
      medicationId: row.medicationId,
      scheduledAt: row.scheduledAt,
      status: _enumByName(DoseStatus.values, row.status, DoseStatus.taken),
      takenAt: row.takenAt,
      dose: row.dose,
      unit: row.unit,
      phaseIndex: row.phaseIndex,
      stockDecremented: row.stockDecremented,
    );
  }

  static DoctorRow doctor(Doctor doctor) {
    return DoctorRow(
      id: doctor.id ?? -1,
      name: doctor.name,
      specialty: doctor.specialty,
      clinic: doctor.clinic,
      phone: doctor.phone,
      address: doctor.address,
      notes: doctor.notes,
      createdAt: doctor.createdAt,
    );
  }

  static VisitPhoto visitPhoto(VisitPhotoRow row) {
    return VisitPhoto(
      id: row.id,
      visitId: row.visitId,
      path: row.path,
      position: row.position,
    );
  }

  static T _enumByName<T extends Enum>(
    List<T> values,
    String name,
    T fallback,
  ) {
    for (final T value in values) {
      if (value.name == name) return value;
    }
    return fallback;
  }

  static List<int> _intList(String value) {
    if (value.trim().isEmpty) return const <int>[];
    return value
        .split(',')
        .map((String part) => int.tryParse(part.trim()))
        .whereType<int>()
        .toList();
  }
}
