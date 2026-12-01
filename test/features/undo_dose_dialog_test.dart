import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/services/toast_service.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/glass_toast.dart';
import 'package:medication_tracker/core/widgets/press_scale.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/doses/presentation/undo_dose_dialog.dart';

Medication _medication() {
  return Medication(
    id: 1,
    name: 'Prednisone',
    startDate: DateTime(2026, 1, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60],
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 5, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
  );
}

DoseEntry _entry({DoseStatus status = DoseStatus.taken}) {
  final DateTime scheduledAt = DateTime(2026, 1, 2, 8);
  return DoseEntry(
    slot: DoseSlot(
      medication: _medication(),
      scheduledAt: scheduledAt,
      dose: 5,
      unit: 'mg',
      phaseIndex: 0,
    ),
    log: DoseLog(
      medicationId: 1,
      scheduledAt: scheduledAt,
      status: status,
      takenAt: scheduledAt,
      dose: 5,
      unit: 'mg',
      stockDecremented: true,
    ),
    now: DateTime(2026, 1, 2, 8, 30),
  );
}

Widget _app(Widget home) {
  return MaterialApp(
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    theme: AppTheme.light(const Locale('en')),
    home: home,
  );
}

Widget _toastApp(Widget home) {
  return MaterialApp(
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    theme: AppTheme.light(const Locale('en')),
    builder: (BuildContext context, Widget? child) {
      return Stack(
        fit: StackFit.expand,
        children: <Widget>[
          child ?? const SizedBox.shrink(),
          const GlassToastHost(),
        ],
      );
    },
    home: home,
  );
}

void main() {
  tearDown(toast.dismiss);

  testWidgets('undo confirmation is disabled briefly and outside tap cancels', (
    WidgetTester tester,
  ) async {
    bool? result;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (BuildContext context) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    TextButton(
                      onPressed: () async {
                        result = await showUndoDoseDialog(
                          context: context,
                          entry: _entry(),
                        );
                      },
                      child: const Text('Open'),
                    ),
                    Text(result?.toString() ?? 'pending'),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Undo this dose?'), findsOneWidget);

    PressScale confirmButton() {
      return tester.widget<PressScale>(
        find
            .ancestor(
              of: find.text('Yes, I did not take it'),
              matching: find.byType(PressScale),
            )
            .first,
      );
    }

    expect(confirmButton().onTap, isNull);
    await tester.tap(find.text('Yes, I did not take it'));
    await tester.pump();
    expect(find.text('Undo this dose?'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1300));
    expect(confirmButton().onTap, isNotNull);

    await tester.tapAt(const Offset(6, 6));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Undo this dose?'), findsNothing);
    expect(result, isFalse);
  });

  testWidgets('cancel and confirm return the expected dialog result', (
    WidgetTester tester,
  ) async {
    bool? result;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (BuildContext context) {
            return Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () async {
                    result = await showUndoDoseDialog(
                      context: context,
                      entry: _entry(),
                    );
                  },
                  child: const Text('Open'),
                ),
              ),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.tap(find.text('Yes, I did not take it'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(result, isTrue);

    await tester.tap(find.text('Open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(result, isFalse);
  });

  testWidgets('toast Undo opens the same warning dialog', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _toastApp(
        Builder(
          builder: (BuildContext context) {
            return Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () {
                    toast.action('Dose marked as taken', 'Undo', () {
                      showUndoDoseDialog(context: context, entry: _entry());
                    });
                  },
                  child: const Text('Show toast'),
                ),
              ),
            );
          },
        ),
      ),
    );
    await tester.tap(find.text('Show toast'));
    await tester.pump();
    expect(find.text('Dose marked as taken'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Undo this dose?'), findsOneWidget);
  });

  testWidgets('a skipped dose uses the lighter skip dialog', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (BuildContext context) {
            return Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () {
                    showUndoDoseDialog(
                      context: context,
                      entry: _entry(status: DoseStatus.skipped),
                    );
                  },
                  child: const Text('Open skip'),
                ),
              ),
            );
          },
        ),
      ),
    );
    await tester.tap(find.text('Open skip'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Undo skip?'), findsOneWidget);
    expect(
      find.text('This will return the dose to your schedule.'),
      findsOneWidget,
    );
  });
}
