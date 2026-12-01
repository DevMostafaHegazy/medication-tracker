import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_colors.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/blister_pack.dart';
import 'package:medication_tracker/core/widgets/blister_slot.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/medications/utils/blister_mapping.dart';

Medication _medication({
  required int id,
  required DateTime createdAt,
  MedicationStatus status = MedicationStatus.active,
  int accent = 0,
}) {
  return Medication(
    id: id,
    name: 'Medication $id',
    startDate: DateTime(2026, 1, 1),
    status: status,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60],
    accentIndex: accent,
    phases: const <MedicationPhase>[
      MedicationPhase(dose: 5, unit: 'mg', durationDays: null),
    ],
    createdAt: createdAt,
    updatedAt: createdAt,
  );
}

BlisterStripData _data(int filled, {int overflow = 0, bool paused = false}) {
  return BlisterStripData(
    slots: <BlisterSlot>[
      for (int index = 0; index < 7; index++)
        if (index < filled)
          BlisterSlot.filled(
            id: '${index + 1}',
            name: 'Medication ${index + 1}',
            accent: AppPalette.coral,
            state: paused && index == 1
                ? BlisterSlotState.paused
                : BlisterSlotState.filled,
          )
        else
          const BlisterSlot.empty(),
    ],
    overflow: overflow,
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
          child: Scaffold(body: Center(child: child)),
        );
      },
    ),
  );
}

void main() {
  group('medication to blister mapping', () {
    test('0, 1, 3, 7, and 9 medications map into seven slots', () {
      expect(blisterStripFor(const <Medication>[]).filledCount, 0);
      expect(blisterStripFor(const <Medication>[]).slots.length, 7);

      final List<Medication> one = <Medication>[
        _medication(id: 1, createdAt: DateTime(2026, 1, 1)),
      ];
      final BlisterStripData oneStrip = blisterStripFor(one);
      expect(oneStrip.filledCount, 1);
      expect(oneStrip.slots.first.id, '1');

      final List<Medication> three = <Medication>[
        _medication(id: 1, createdAt: DateTime(2026, 1, 1)),
        _medication(id: 2, createdAt: DateTime(2026, 1, 2)),
        _medication(id: 3, createdAt: DateTime(2026, 1, 3)),
      ];
      expect(blisterStripFor(three).filledCount, 3);

      final List<Medication> seven = <Medication>[
        for (int id = 1; id <= 7; id++)
          _medication(id: id, createdAt: DateTime(2026, 1, id)),
      ];
      expect(blisterStripFor(seven).overflow, 0);

      final List<Medication> nine = <Medication>[
        for (int id = 1; id <= 9; id++)
          _medication(id: id, createdAt: DateTime(2026, 1, id)),
      ];
      final BlisterStripData nineStrip = blisterStripFor(
        nine.reversed.toList(),
      );
      expect(nineStrip.filledCount, 7);
      expect(nineStrip.overflow, 2);
    });

    test('paused medications dim, finished medications disappear', () {
      final List<Medication> list = <Medication>[
        _medication(id: 1, createdAt: DateTime(2026, 1, 1)),
        _medication(
          id: 2,
          createdAt: DateTime(2026, 1, 2),
          status: MedicationStatus.paused,
        ),
        _medication(
          id: 3,
          createdAt: DateTime(2026, 1, 3),
          status: MedicationStatus.finished,
        ),
      ];
      final BlisterStripData strip = blisterStripFor(list);
      expect(strip.filledCount, 2);
      expect(strip.slots[0].id, '1');
      expect(strip.slots[1].id, '2');
      expect(strip.slots[1].isPaused, isTrue);
      expect(strip.slots[2].isFilled, isFalse);
    });

    test('fills oldest creation first even when input is newest first', () {
      final List<Medication> newestFirst = <Medication>[
        _medication(id: 1, createdAt: DateTime(2026, 3, 1)),
        _medication(id: 9, createdAt: DateTime(2026, 1, 1)),
        _medication(id: 4, createdAt: DateTime(2026, 2, 1)),
      ];
      final BlisterStripData strip = blisterStripFor(newestFirst);
      expect(strip.slots[0].id, '9');
      expect(strip.slots[1].id, '4');
      expect(strip.slots[2].id, '1');
    });
  });

  group('BlisterPack widget', () {
    testWidgets('empty and filled slots use their distinct tap callbacks', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      int emptyTaps = 0;
      BlisterSlot? tapped;

      await tester.pumpWidget(
        _app(
          SizedBox(
            width: 320,
            child: BlisterPack(
              data: _data(1),
              onEmptyTap: () => emptyTaps++,
              onFilledTap: (BlisterSlot slot) => tapped = slot,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey<String>('blister-slot-1')));
      await tester.pump();
      expect(emptyTaps, 1);
      await tester.tap(find.byKey(const ValueKey<String>('blister-slot-0')));
      await tester.pump();
      expect(tapped?.id, '1');
      expect(tester.takeException(), isNull);
    });

    testWidgets('first load shows no drop, a real addition does', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final ValueNotifier<int> filled = ValueNotifier<int>(0);
      addTearDown(filled.dispose);

      await tester.pumpWidget(
        _app(
          SizedBox(
            width: 320,
            child: ValueListenableBuilder<int>(
              valueListenable: filled,
              builder: (BuildContext context, int value, Widget? child) {
                return BlisterPack(
                  data: _data(value),
                  onEmptyTap: () {},
                  onFilledTap: (BlisterSlot _) {},
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey<String>('blister-filling-1')),
        findsNothing,
      );

      filled.value = 1;
      await tester.pump();
      expect(
        find.byKey(const ValueKey<String>('blister-filling-1')),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(seconds: 1));
      expect(
        find.byKey(const ValueKey<String>('blister-filling-1')),
        findsNothing,
      );
    });

    testWidgets('the first loaded medication list fills silently', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final ValueNotifier<int> filled = ValueNotifier<int>(0);
      final ValueNotifier<bool> ready = ValueNotifier<bool>(false);
      addTearDown(filled.dispose);
      addTearDown(ready.dispose);

      await tester.pumpWidget(
        _app(
          SizedBox(
            width: 320,
            child: AnimatedBuilder(
              animation: Listenable.merge(<Listenable>[filled, ready]),
              builder: (BuildContext context, Widget? child) {
                return BlisterPack(
                  data: _data(filled.value),
                  allowFillAnimation: ready.value,
                  onEmptyTap: () {},
                  onFilledTap: (BlisterSlot _) {},
                );
              },
            ),
          ),
        ),
      );
      await tester.pump();
      ready.value = true;
      filled.value = 3;
      await tester.pump();
      expect(
        find.byKey(const ValueKey<String>('blister-filling-1')),
        findsNothing,
      );
    });

    testWidgets('a first-load strip never plays the drop', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          SizedBox(
            width: 320,
            child: BlisterPack(
              data: _data(1),
              onEmptyTap: () {},
              onFilledTap: (BlisterSlot _) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey<String>('blister-filling-1')),
        findsNothing,
      );
    });

    testWidgets('an offscreen strip does not animate a fill', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final ValueNotifier<int> filled = ValueNotifier<int>(0);
      addTearDown(filled.dispose);

      await tester.pumpWidget(
        _app(
          TickerMode(
            enabled: false,
            child: SizedBox(
              width: 320,
              child: ValueListenableBuilder<int>(
                valueListenable: filled,
                builder: (BuildContext context, int value, Widget? child) {
                  return BlisterPack(
                    data: _data(value),
                    onEmptyTap: () {},
                    onFilledTap: (BlisterSlot _) {},
                  );
                },
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      filled.value = 1;
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        find.byKey(const ValueKey<String>('blister-filling-1')),
        findsNothing,
      );
    });

    testWidgets('RTL starts the fill order on the right', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          SizedBox(
            width: 320,
            child: BlisterPack(
              data: _data(3),
              onEmptyTap: () {},
              onFilledTap: (BlisterSlot _) {},
            ),
          ),
          locale: const Locale('ar'),
        ),
      );
      await tester.pumpAndSettle();
      final Offset first = tester.getCenter(
        find.byKey(const ValueKey<String>('blister-slot-0')),
      );
      final Offset second = tester.getCenter(
        find.byKey(const ValueKey<String>('blister-slot-1')),
      );
      expect(first.dx, greaterThan(second.dx));
      expect(tester.takeException(), isNull);
    });

    testWidgets('320 width plus large text never overflows, including +N', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(320, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _app(
          SizedBox(
            width: 320,
            child: BlisterPack(
              data: _data(7, overflow: 2),
              onEmptyTap: () {},
              onFilledTap: (BlisterSlot _) {},
            ),
          ),
          scale: 1.7,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('+2'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
