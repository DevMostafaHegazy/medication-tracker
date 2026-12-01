import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/doctor_dao.dart';
import 'daos/dose_dao.dart';
import 'daos/medication_dao.dart';
import 'daos/visit_dao.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// Offline SQLite database. Every isolate opens its own instance.
@DriftDatabase(
  tables: <Type>[
    MedicationRows,
    PhaseRows,
    DoseLogRows,
    DoctorRows,
    VisitRows,
    VisitPhotoRows,
  ],
  daos: <Type>[MedicationDao, DoseDao, DoctorDao, VisitDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.addColumn(doseLogRows, doseLogRows.stockDecremented);
          // Old taken logs count as stock-decrementing only when the linked
          // medication actually tracked pills.
          await customStatement('''
            UPDATE dose_log_rows
            SET stock_decremented = 1
            WHERE status = 'taken'
              AND medication_id IN (
                SELECT id FROM medication_rows WHERE pills_remaining IS NOT NULL
              )
          ''');
        }
      },
      beforeOpen: (OpeningDetails details) async {
        await customStatement('PRAGMA journal_mode = WAL');
      },
    );
  }
}

/// Opens the app database in the application support directory.
///
/// [background] should be true inside notification isolates, where spawning
/// another worker isolate is unnecessary.
Future<AppDatabase> openAppDatabase({bool background = false}) async {
  final Directory support = await getApplicationSupportDirectory();
  final File file = File(p.join(support.path, 'medication_tracker.sqlite'));
  if (!await support.exists()) {
    await support.create(recursive: true);
  }
  final QueryExecutor executor = background
      ? NativeDatabase(file)
      : NativeDatabase.createInBackground(file);
  return AppDatabase(executor);
}
