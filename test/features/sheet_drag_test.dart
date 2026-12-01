import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/theme/app_colors.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/glass_sheet_scaffold.dart';

void main() {
  testWidgets('swiping the sheet body expands it', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final GlobalKey headerKey = GlobalKey();
    final GlobalKey bodyKey = GlobalKey();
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
          body: GlassSheetScaffold(
            backdrop: const ColoredBox(color: AppPalette.heroRed),
            hero: const SizedBox.shrink(),
            sheetHeader: SizedBox(
              key: headerKey,
              height: 48,
              child: const Text('Schedule'),
            ),
            sheetBody: Column(
              children: <Widget>[
                for (int index = 0; index < 12; index++)
                  SizedBox(
                    key: index == 0 ? bodyKey : null,
                    height: 84,
                    child: Text('Dose $index'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    final double collapsedY = tester.getTopLeft(find.byKey(headerKey)).dy;
    await tester.drag(find.byKey(bodyKey), const Offset(0, -320));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    final double expandedY = tester.getTopLeft(find.byKey(headerKey)).dy;
    expect(expandedY, lessThan(collapsedY - 150));

    // Once expanded, a body drag scrolls the list rather than moving the
    // sheet.
    await tester.dragFrom(const Offset(195, 620), const Offset(0, -220));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.getTopLeft(find.byKey(headerKey)).dy, closeTo(expandedY, 4));

    // Back at the top, a downward body swipe collapses the sheet.
    await tester.dragFrom(const Offset(195, 620), const Offset(0, 400));
    await tester.pump(const Duration(seconds: 1));
    await tester.dragFrom(const Offset(195, 620), const Offset(0, 300));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    expect(
      tester.getTopLeft(find.byKey(headerKey)).dy,
      greaterThan(expandedY + 100),
    );
  });
}
