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
import 'package:medication_tracker/features/today/providers/today_providers.dart';
import 'package:medication_tracker/features/today/widgets/dose_row.dart';
import 'package:medication_tracker/features/today/widgets/today_sheet.dart';

Medication _medication() {
  return Medication(
    id: 1,
    name: 'Prednisone with a longer name',
    startDate: DateTime(2026, 11, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60],
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 7.5, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 11, 1),
    updatedAt: DateTime(2026, 11, 1),
  );
}

DoseEntry _entry({bool taken = false}) {
  final DateTime at = DateTime(2026, 11, 30, 8, 0);
  return DoseEntry(
    slot: DoseSlot(
      medication: _medication(),
      scheduledAt: at,
      dose: 7.5,
      unit: 'mg',
      phaseIndex: 0,
    ),
    log: taken
        ? DoseLog(
            medicationId: 1,
            scheduledAt: at,
            status: DoseStatus.taken,
            dose: 7.5,
            unit: 'mg',
          )
        : null,
    now: DateTime(2026, 11, 30, 7, 45),
  );
}

TodayData _data() {
  return TodayData(
    date: DateTime(2026, 11, 30),
    sections: <PeriodDoses>[
      PeriodDoses(period: DosePeriod.morning, entries: <DoseEntry>[_entry()]),
    ],
    total: 1,
    taken: 0,
  );
}

Future<void> _pump(WidgetTester tester, Locale locale, double scale) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      theme: AppTheme.dark(locale),
      home: Builder(
        builder: (BuildContext context) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              size: const Size(390, 844),
              textScaler: TextScaler.linear(scale),
            ),
            child: Scaffold(
              body: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    TodaySheetHeader(
                      data: _data(),
                      selectedDate: DateTime(2026, 11, 30),
                      today: DateTime(2026, 11, 30),
                      onSelect: (DateTime _) {},
                      onPreviousWeek: () {},
                      onNextWeek: () {},
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: DoseRow(
                        entry: _entry(taken: true),
                        onTaken: () async {},
                        onSkipped: () async {},
                        onUndo: () async {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 600));
}

void main() {
  testWidgets('Today sheet fits English and Arabic at 1.7 text', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pump(tester, const Locale('en'), 1.7);
    expect(tester.takeException(), isNull);
    await _pump(tester, const Locale('ar'), 1.7);
    expect(tester.takeException(), isNull);
  });
}
