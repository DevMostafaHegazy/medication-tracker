import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/features/today/utils/today_hero.dart';
import 'package:medication_tracker/features/today/widgets/today_hero_content.dart';

void main() {
  testWidgets('empty hero is honest, inviting, and opens the add flow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    int added = 0;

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
          body: TodayHeroContent(
            model: const TodayHeroModel(
              kind: TodayHeroKind.noDoses,
              taken: 0,
              total: 0,
            ),
            dayLabel: 'Today',
            busy: false,
            loading: false,
            noMedications: true,
            onTaken: () {},
            onAdd: () => added++,
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Medications'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.text('Add your first medication'), findsOneWidget);
    expect(find.text('Add medication'), findsOneWidget);

    await tester.tap(find.text('Add medication'));
    await tester.pump();
    expect(added, 1);
    expect(tester.takeException(), isNull);
  });
}
