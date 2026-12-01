import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/history/presentation/history_day_screen.dart';

Medication _medication() {
  return Medication(
    id: 1,
    name: 'Past dose',
    startDate: DateTime(2026, 1, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60],
    pillsRemaining: 5,
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 5, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
  );
}

DoseEntry _entry({required bool taken}) {
  final DateTime scheduledAt = DateTime(2026, 1, 2, 8);
  return DoseEntry(
    slot: DoseSlot(
      medication: _medication(),
      scheduledAt: scheduledAt,
      dose: 5,
      unit: 'mg',
      phaseIndex: 0,
    ),
    log: taken
        ? DoseLog(
            medicationId: 1,
            scheduledAt: scheduledAt,
            status: DoseStatus.taken,
            takenAt: scheduledAt,
            dose: 5,
            unit: 'mg',
            stockDecremented: true,
          )
        : null,
    now: DateTime(2026, 1, 3, 9),
  );
}

void main() {
  testWidgets('a past taken history row exposes its Undo action', (
    WidgetTester tester,
  ) async {
    bool undone = false;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        theme: AppTheme.dark(const Locale('en')),
        home: Scaffold(
          body: SingleChildScrollView(
            child: HistoryDoseRow(
              entry: _entry(taken: true),
              onUndo: () => undone = true,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Undo'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    expect(undone, isTrue);
  });

  testWidgets('a missed history row has no Undo action', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        theme: AppTheme.dark(const Locale('en')),
        home: Scaffold(
          body: SingleChildScrollView(
            child: HistoryDoseRow(entry: _entry(taken: false), onUndo: () {}),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Undo'), findsNothing);
  });
}
