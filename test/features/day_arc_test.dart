import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/features/today/presentation/widgets/day_arc.dart';
import 'package:medication_tracker/features/today/presentation/widgets/day_arc_math.dart';

DayArcDose _dose(
  DateTime at, {
  DayArcMarkState state = DayArcMarkState.upcoming,
}) {
  return DayArcDose(
    identityKey: '1:${at.millisecondsSinceEpoch}',
    medicationName: 'Aspirin',
    scheduledAt: at,
    state: state,
  );
}

Widget _app(
  Widget child, {
  Locale locale = const Locale('en'),
  double scale = 1,
}) {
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
            size: const Size(320, 800),
            textScaler: TextScaler.linear(scale),
          ),
          child: Scaffold(
            body: Center(child: SizedBox(width: 320, child: child)),
          ),
        );
      },
    ),
  );
}

void main() {
  testWidgets('tapping a mark shows a chip and auto-dismisses it', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final DateTime day = DateTime(2026, 12, 1);
    final DateTime now = DateTime(2026, 12, 1, 10);
    final DateTime doseAt = DateTime(2026, 12, 1, 12);

    await tester.pumpWidget(
      _app(
        DayArc(doses: <DayArcDose>[_dose(doseAt)], selectedDay: day, now: now),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    final Offset local = DayArcMath.pointOnArc(
      fraction: DayArcMath.fractionForTime(doseAt),
      size: const Size(320, 96),
      rtl: false,
    );
    await tester.tapAt(tester.getTopLeft(find.byType(DayArc)) + local);
    await tester.pump();
    expect(find.textContaining('Aspirin'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2600));
    expect(find.textContaining('Aspirin'), findsNothing);
  });

  testWidgets('the orb only exists when the selected day is today', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final DateTime now = DateTime(2026, 12, 1, 10);

    await tester.pumpWidget(
      _app(
        DayArc(
          doses: const <DayArcDose>[],
          selectedDay: DateTime(2026, 11, 30),
          now: now,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey<String>('day-arc-orb')), findsNothing);

    await tester.pumpWidget(
      _app(
        DayArc(
          doses: const <DayArcDose>[],
          selectedDay: DateTime(2026, 12, 1),
          now: now,
        ),
      ),
    );
    await tester.pump();
    expect(find.byKey(const ValueKey<String>('day-arc-orb')), findsOneWidget);
  });

  testWidgets('320 width and large text do not overflow, RTL included', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final DateTime now = DateTime(2026, 12, 1, 10);
    final List<DayArcDose> doses = <DayArcDose>[
      for (int index = 0; index < 7; index++)
        _dose(
          DateTime(2026, 12, 1, 8 + index),
          state: index.isEven ? DayArcMarkState.upcoming : DayArcMarkState.late,
        ),
    ];

    for (final Locale locale in <Locale>[
      const Locale('en'),
      const Locale('ar'),
    ]) {
      await tester.pumpWidget(
        _app(
          DayArc(doses: doses, selectedDay: DateTime(2026, 12, 1), now: now),
          locale: locale,
          scale: 1.7,
        ),
      );
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull);
    }
  });
}
