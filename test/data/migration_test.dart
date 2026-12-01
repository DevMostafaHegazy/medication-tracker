import 'package:drift/drift.dart' show QueryRow;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/data/database/app_database.dart';

void main() {
  test('migration v1 to v2 backfills stock decrements safely', () async {
    final AppDatabase db = AppDatabase(
      NativeDatabase.memory(
        setup: (database) {
          database.execute('''
            CREATE TABLE medication_rows (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              start_date INTEGER NOT NULL,
              end_date INTEGER,
              status TEXT NOT NULL,
              status_changed_at INTEGER,
              schedule_type TEXT NOT NULL,
              times TEXT NOT NULL DEFAULT '',
              interval_hours INTEGER NOT NULL DEFAULT 8,
              weekdays TEXT NOT NULL DEFAULT '',
              pills_remaining INTEGER,
              accent_index INTEGER NOT NULL DEFAULT 0,
              notes TEXT NOT NULL DEFAULT '',
              visit_id INTEGER,
              refill_alerted INTEGER NOT NULL DEFAULT 0,
              created_at INTEGER NOT NULL,
              updated_at INTEGER NOT NULL
            )
          ''');
          database.execute('''
            CREATE TABLE dose_log_rows (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              medication_id INTEGER NOT NULL,
              scheduled_at INTEGER NOT NULL,
              status TEXT NOT NULL,
              taken_at INTEGER,
              dose REAL NOT NULL,
              unit TEXT NOT NULL,
              phase_index INTEGER,
              UNIQUE(medication_id, scheduled_at)
            )
          ''');
          database.execute('''
            INSERT INTO medication_rows
              (id, name, start_date, status, schedule_type,
               pills_remaining, created_at, updated_at)
            VALUES (1, 'Tracked', 1, 'active', 'fixed', 10, 1, 1)
          ''');
          database.execute('''
            INSERT INTO medication_rows
              (id, name, start_date, status, schedule_type,
               pills_remaining, created_at, updated_at)
            VALUES (2, 'Untracked', 1, 'active', 'fixed', NULL, 1, 1)
          ''');
          database.execute('''
            INSERT INTO dose_log_rows
              (medication_id, scheduled_at, status, taken_at, dose, unit)
            VALUES
              (1, 1000, 'taken', 1000, 1, 'mg'),
              (2, 1000, 'taken', 1000, 1, 'mg'),
              (1, 2000, 'skipped', 2000, 1, 'mg')
          ''');
          database.execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(db.close);

    final List<QueryRow> rows = await db
        .customSelect(
          'SELECT id, stock_decremented FROM dose_log_rows ORDER BY id',
        )
        .get();
    expect(rows.length, 3);
    expect(rows[0].data['stock_decremented'], 1);
    expect(rows[1].data['stock_decremented'], 0);
    expect(rows[2].data['stock_decremented'], 0);
  });
}
