import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/providers/content_providers.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/today/presentation/today_hero_host.dart';
import 'package:medication_tracker/features/today/providers/today_providers.dart';

Medication _medication() {
  return Medication(
    id: 1,
    name: 'Prednisone',
    startDate: DateTime(2026, 12, 1),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60],
    accentIndex: 0,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 5, unit: 'mg', durationDays: null),
    ],
    createdAt: DateTime(2026, 12, 1),
    updatedAt: DateTime(2026, 12, 1),
  );
}

TodayData _today() {
  return TodayData(
    date: DateTime(2026, 12, 1),
    sections: const <PeriodDoses>[],
    total: 0,
    taken: 0,
  );
}

Widget _app(StreamController<List<Medication>> controller) {
  return ProviderScope(
    overrides: [
      medicationsProvider.overrideWith((Ref ref) => controller.stream),
      todayDataProvider.overrideWith((Ref ref) async => _today()),
    ],
    child: MaterialApp(
      locale: const Locale('en'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      theme: AppTheme.dark(const Locale('en')),
      home: const Scaffold(body: TodayHeroHost()),
    ),
  );
}

void main() {
  testWidgets('first medication fills the strip, waits, then cross-fades', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final StreamController<List<Medication>> controller =
        StreamController<List<Medication>>(sync: true);
    addTearDown(controller.close);
    controller.add(const <Medication>[]);

    await tester.pumpWidget(_app(controller));
    await tester.pumpAndSettle();
    expect(find.text('Add your first medication'), findsOneWidget);

    controller.add(<Medication>[_medication()]);
    await tester.pump();
    expect(find.text('Add your first medication'), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('blister-filling-1')),
      findsOneWidget,
    );

    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.text('Add your first medication'), findsNothing);
    expect(find.text('No doses'), findsOneWidget);
  });

  testWidgets('a first load with data never celebrates', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final StreamController<List<Medication>> controller =
        StreamController<List<Medication>>(sync: true);
    addTearDown(controller.close);
    controller.add(<Medication>[_medication()]);

    await tester.pumpWidget(_app(controller));
    await tester.pumpAndSettle();
    expect(find.text('Add your first medication'), findsNothing);
    expect(find.text('No doses'), findsOneWidget);
  });

  testWidgets('disposing during the celebration cancels cleanly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final StreamController<List<Medication>> controller =
        StreamController<List<Medication>>(sync: true);
    addTearDown(controller.close);
    controller.add(const <Medication>[]);

    await tester.pumpWidget(_app(controller));
    await tester.pumpAndSettle();
    controller.add(<Medication>[_medication()]);
    await tester.pump(const Duration(milliseconds: 100));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
    expect(tester.takeException(), isNull);
  });
}
