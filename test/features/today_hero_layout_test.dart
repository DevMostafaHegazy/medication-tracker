import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_colors.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/theme/app_tokens.dart';
import 'package:medication_tracker/core/widgets/blister_pack.dart';
import 'package:medication_tracker/core/widgets/blister_slot.dart';
import 'package:medication_tracker/core/widgets/glass_sheet_scaffold.dart';
import 'package:medication_tracker/core/widgets/hero_backdrop.dart';
import 'package:medication_tracker/core/widgets/hero_count.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/features/today/utils/today_hero.dart';
import 'package:medication_tracker/features/today/widgets/hero_copy.dart';
import 'package:medication_tracker/features/today/widgets/today_hero_content.dart';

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

TodayHeroModel _model() {
  final DateTime at = DateTime(2026, 12, 1, 20);
  final DoseEntry entry = DoseEntry(
    slot: DoseSlot(
      medication: _medication(),
      scheduledAt: at,
      dose: 5,
      unit: 'mg',
      phaseIndex: 0,
    ),
    now: DateTime(2026, 12, 1, 18),
  );
  return resolveTodayHero(entries: <DoseEntry>[entry], taken: 0, total: 1);
}

BlisterStripData _blister() {
  return BlisterStripData(
    slots: <BlisterSlot>[
      for (int index = 0; index < 7; index++)
        if (index < 3)
          BlisterSlot.filled(
            id: '${index + 1}',
            name: 'Medication ${index + 1}',
            accent: AppPalette.coral,
          )
        else
          const BlisterSlot.empty(),
    ],
  );
}

Widget _app({
  required Size size,
  required bool empty,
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
          data: MediaQuery.of(context)
              .copyWith(size: size, textScaler: TextScaler.linear(scale)),
          child: GlassSheetScaffold(
            backdrop: const HeroBackdrop(heightFraction: 0.70),
            hero: TodayHeroContent(
              model: empty ? null : _model(),
              dayLabel: 'Today',
              busy: false,
              loading: false,
              noMedications: empty,
              blister: _blister(),
              onTaken: () {},
              onAdd: () {},
            ),
            sheetHeader: const Text('Today'),
            sheetBody: const SizedBox(height: 300),
          ),
        );
      },
    ),
  );
}

void main() {
  for (final Size size in <Size>[const Size(360, 800), const Size(320, 640)]) {
    for (final bool empty in <bool>[true, false]) {
      testWidgets(
        'hero does not cross the collapsed sheet at $size empty=$empty',
        (WidgetTester tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);

          await tester.pumpWidget(
            _app(
              size: size,
              empty: empty,
              locale: const Locale('ar'),
              scale: 1.7,
            ),
          );
          await tester.pump(const Duration(milliseconds: 700));

          final double collapsedTop =
              size.height * GlassTokens.sheetCollapsedFraction;
          final Finder content = empty
              ? find.byKey(const ValueKey<String>('blister-strip'))
              : find.byType(HeroCopy);
          final Rect rect = tester.getRect(content);
          expect(rect.bottom, lessThanOrEqualTo(collapsedTop - 4));
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump();
        },
      );
    }
  }

  testWidgets('Medications hero strip clears the collapsed sheet at 320', (
    WidgetTester tester,
  ) async {
    const Size size = Size(320, 640);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        theme: AppTheme.dark(const Locale('ar')),
        home: Builder(
          builder: (BuildContext context) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(size: size, textScaler: const TextScaler.linear(1.7)),
              child: GlassSheetScaffold(
                backdrop: const HeroBackdrop(heightFraction: 0.70),
                hero: HeroCountContent(
                  label: 'Active medications',
                  value: '9',
                  caption: 'Medications',
                  footer: BlisterPack(
                    data: _blister(),
                    onEmptyTap: () {},
                    onFilledTap: (BlisterSlot _) {},
                  ),
                ),
                sheetHeader: const Text('Medications'),
                sheetBody: const SizedBox(height: 300),
              ),
            );
          },
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 700));
    final Rect rect = tester.getRect(
      find.byKey(const ValueKey<String>('blister-strip')),
    );
    expect(
      rect.bottom,
      lessThanOrEqualTo(size.height * GlassTokens.sheetCollapsedFraction - 4),
    );
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
