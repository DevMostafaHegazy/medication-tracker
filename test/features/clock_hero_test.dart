import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_colors.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/today/utils/today_hero.dart';
import 'package:medication_tracker/features/today/widgets/clock_models.dart';
import 'package:medication_tracker/features/today/widgets/hero_copy.dart';
import 'package:medication_tracker/features/today/widgets/today_hero_content.dart';

Medication _medication() {
  return Medication(
    id: 1,
    name: 'test',
    startDate: DateTime(2026, 12, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[20 * 60],
    accentIndex: 1,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 500, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 12, 1),
    updatedAt: DateTime(2026, 12, 1),
  );
}

TodayHeroModel _model() {
  final DateTime at = DateTime(2026, 12, 1, 20);
  final DoseEntry entry = DoseEntry(
    slot: DoseSlot(
      medication: _medication(),
      scheduledAt: at,
      dose: 500,
      unit: 'mg',
      phaseIndex: 0,
    ),
    now: DateTime(2026, 12, 1, 14),
  );
  return resolveTodayHero(entries: <DoseEntry>[entry], taken: 0, total: 1);
}

List<ClockDose> _doses() {
  return <ClockDose>[
    ClockDose(
      identityKey: '1:${DateTime(2026, 12, 1, 20).millisecondsSinceEpoch}',
      scheduledAt: DateTime(2026, 12, 1, 20),
      color: AccentPalette.at(1).fill,
    ),
  ];
}

Widget _app(Size size) {
  return MaterialApp(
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
      body: SizedBox(
        width: size.width,
        height: size.height,
        child: TodayHeroContent(
          model: _model(),
          dayLabel: 'Today',
          busy: false,
          onTaken: () {},
          onAdd: () {},
          clockDoses: _doses(),
          selectedDay: DateTime(2026, 12, 1),
        ),
      ),
    ),
  );
}

void main() {
  for (final double width in <double>[360, 411, 600]) {
    testWidgets('clock hero lays out without overflow at width $width', (
      WidgetTester tester,
    ) async {
      const double height = 800;
      tester.view.physicalSize = Size(width, height);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_app(Size(width, height)));
      await tester.pump(const Duration(milliseconds: 950));

      expect(tester.takeException(), isNull);
      expect(find.byType(TodayHeroContent), findsOneWidget);
      expect(find.textContaining('Next dose'), findsNothing);

      final Size clock = tester.getSize(
        find.byKey(const ValueKey<String>('clock-face')),
      );
      expect(clock.width, closeTo(clock.height, 0.01));
      expect(clock.width, lessThanOrEqualTo(width - 40 + 0.01));
      expect(
        tester.getCenter(find.byKey(const ValueKey<String>('clock-face'))).dx,
        closeTo(width / 2, 0.01),
      );

      final List<Text> texts = tester
          .widgetList<Text>(
            find.descendant(
              of: find.byType(HeroCopy),
              matching: find.byType(Text),
            ),
          )
          .toList();
      expect(texts, isNotEmpty);
      for (final Text text in texts) {
        expect(text.textAlign, TextAlign.center);
      }
    });
  }
}
