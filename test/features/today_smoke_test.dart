import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_colors.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/glass_sheet_scaffold.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/today/utils/today_hero.dart';
import 'package:medication_tracker/features/today/widgets/today_hero_content.dart';

Medication _medication() {
  return Medication(
    id: 1,
    name: 'Prednisone',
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

TodayHeroModel _model() {
  final DateTime at = DateTime(2026, 11, 30, 8, 0);
  final DoseEntry entry = DoseEntry(
    slot: DoseSlot(
      medication: _medication(),
      scheduledAt: at,
      dose: 7.5,
      unit: 'mg',
      phaseIndex: 0,
    ),
    now: DateTime(2026, 11, 30, 7, 45),
  );
  return resolveTodayHero(entries: <DoseEntry>[entry], taken: 0, total: 1);
}

Widget _app(Locale locale, Widget child, {double scale = 1}) {
  return MaterialApp(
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
            body: ColoredBox(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: child,
            ),
          ),
        );
      },
    ),
  );
}

void main() {
  testWidgets('Today hero fits in English and Arabic at large text', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    for (final Locale locale in <Locale>[
      const Locale('en'),
      const Locale('ar'),
    ]) {
      await tester.pumpWidget(
        _app(
          locale,
          TodayHeroContent(
            model: _model(),
            dayLabel: 'Today',
            busy: false,
            onTaken: () {},
            onAdd: () {},
            undoLabel: 'Undo',
            onUndo: () {},
          ),
          scale: 1.4,
        ),
      );
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('Glass sheet scaffold lays out without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _app(
        const Locale('en'),
        GlassSheetScaffold(
          backdrop: const ColoredBox(color: AppPalette.heroRed),
          hero: const SizedBox.shrink(),
          sheetHeader: const Text('Today'),
          sheetBody: Column(
            children: <Widget>[
              for (int index = 0; index < 6; index++)
                const Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: SizedBox(height: 72),
                ),
            ],
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(tester.takeException(), isNull);
  });
}
