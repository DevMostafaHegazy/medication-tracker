import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/layout/app_layout.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/glass_page_scaffold.dart';

void main() {
  testWidgets('the end of a tab-screen list clears the floating bar', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final GlobalKey lastKey = GlobalKey();
    final GlobalKey barKey = GlobalKey();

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
        theme: AppTheme.light(const Locale('en')),
        home: Builder(
          builder: (BuildContext context) {
            final double inset = MediaQuery.paddingOf(context).bottom;
            return TabBarClearanceScope(
              clearance: AppLayout.tabBarClearance + inset,
              child: Stack(
                children: <Widget>[
                  Positioned.fill(
                    child: GlassPageScaffold(
                      title: 'Settings',
                      hasTabBar: true,
                      slivers: <Widget>[
                        SliverPadding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          sliver: SliverList.list(
                            children: <Widget>[
                              for (int index = 0; index < 30; index++)
                                SizedBox(
                                  key: index == 29 ? lastKey : null,
                                  height: 80,
                                  child: Text('Row $index'),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: AppLayout.tabBarBottomMargin + inset,
                    child: SizedBox(
                      key: barKey,
                      height: AppLayout.tabBarHeight,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
    await tester.pump();

    final ScrollableState scrollable = tester.state<ScrollableState>(
      find.byType(Scrollable).first,
    );
    scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
    await tester.pump();

    final double lastBottom = tester.getBottomLeft(find.byKey(lastKey)).dy;
    final double barTop = tester.getTopLeft(find.byKey(barKey)).dy;
    expect(lastBottom, lessThan(barTop));
    expect(barTop - lastBottom, greaterThanOrEqualTo(16));
    expect(tester.takeException(), isNull);
  });
}
