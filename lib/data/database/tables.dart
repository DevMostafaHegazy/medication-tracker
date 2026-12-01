import 'package:drift/drift.dart';

/// Main medication row. Phases live in [PhaseRows].
@DataClassName('MedicationRow')
class MedicationRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get status => text()();
  DateTimeColumn get statusChangedAt => dateTime().nullable()();
  TextColumn get scheduleType => text()();
  TextColumn get times => text().withDefault(const Constant(''))();
  IntColumn get intervalHours => integer().withDefault(const Constant(8))();
  TextColumn get weekdays => text().withDefault(const Constant(''))();
  IntColumn get pillsRemaining => integer().nullable()();
  IntColumn get accentIndex => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  IntColumn get visitId => integer().nullable()();
  BoolColumn get refillAlerted =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Ordered taper phases. A steady medication has one row.
@DataClassName('PhaseRow')
class PhaseRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get medicationId => integer()();
  IntColumn get position => integer()();
  RealColumn get dose => real()();
  TextColumn get unit => text()();
  IntColumn get durationDays => integer().nullable()();
}

/// Explicit user action for a scheduled dose. Missed doses are derived.
@DataClassName('DoseLogRow')
class DoseLogRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get medicationId => integer()();
  DateTimeColumn get scheduledAt => dateTime()();
  TextColumn get status => text()();
  DateTimeColumn get takenAt => dateTime().nullable()();
  RealColumn get dose => real()();
  TextColumn get unit => text()();
  IntColumn get phaseIndex => integer().nullable()();
  BoolColumn get stockDecremented =>
      boolean().withDefault(const Constant(false))();

  @override
  List<Set<Column<Object>>> get uniqueKeys => <Set<Column<Object>>>[
    <Column<Object>>{medicationId, scheduledAt},
  ];
}

@DataClassName('DoctorRow')
/// Doctor table.
class DoctorRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get specialty => text().withDefault(const Constant(''))();
  TextColumn get clinic => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('VisitRow')
/// Visit table.
class VisitRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get doctorId => integer()();
  DateTimeColumn get date => dateTime()();
  TextColumn get reason => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  DateTimeColumn get nextVisitDate => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

@DataClassName('VisitPhotoRow')
/// Prescription photo table.
class VisitPhotoRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get visitId => integer()();
  TextColumn get path => text()();
  IntColumn get position => integer()();
}
