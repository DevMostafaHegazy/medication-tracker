import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/features/settings/presentation/about_screen.dart';

void main() {
  testWidgets('About shows the notice and both developer link rows', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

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
        home: const AboutScreen(),
      ),
    );
    await tester.pump();

    expect(find.text('Important notice'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Mostafa Hegazy'),
      220,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump();

    expect(find.text('Developer'), findsOneWidget);
    expect(find.text('Open source'), findsOneWidget);
    expect(find.text('GitHub'), findsOneWidget);
    expect(find.text('Facebook'), findsOneWidget);
    expect(find.byIcon(CupertinoIcons.arrow_up_right), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });
}
