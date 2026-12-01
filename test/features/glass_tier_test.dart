import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/settings/app_settings.dart';
import 'package:medication_tracker/core/theme/app_colors.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/glass_config.dart';
import 'package:medication_tracker/core/widgets/glass_sheet_scaffold.dart';

Widget _sheet() {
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
    home: const Scaffold(
      body: GlassSheetScaffold(
        backdrop: ColoredBox(color: AppPalette.heroRed),
        hero: SizedBox.shrink(),
        sheetHeader: Text('Today'),
        sheetBody: SizedBox(height: 200),
      ),
    ),
  );
}

Future<ShapeDecoration> _decoration(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 600));
  final DecoratedBox box = tester.widget<DecoratedBox>(
    find.byKey(const ValueKey<String>('glass-surface-fill')),
  );
  return box.decoration as ShapeDecoration;
}

void main() {
  tearDown(() {
    GlassConfig.configure(quality: GlassQuality.lite);
  });

  testWidgets('lite and full use the same dark fill for 10 simulated seconds', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    GlassConfig.configure(quality: GlassQuality.lite);
    await tester.pumpWidget(_sheet());
    final ShapeDecoration lite = await _decoration(tester);
    expect(find.byType(BackdropFilter), findsNothing);
    final Color liteStart = lite.color!;
    await tester.pump(const Duration(seconds: 10));
    final Color liteEnd = (await _decoration(tester)).color!;

    GlassConfig.configure(quality: GlassQuality.full);
    await tester.pumpWidget(_sheet());
    final ShapeDecoration full = await _decoration(tester);
    expect(find.byType(BackdropFilter), findsOneWidget);
    final Color fullStart = full.color!;

    expect(liteStart, liteEnd, reason: 'Lite fill must not change over time');
    expect(fullStart, liteStart, reason: 'Tiers must share one fill token');
    expect(fullStart, AppColors.dark.glassTint);
    expect(fullStart.a, greaterThan(0.45));
    expect(fullStart.a, lessThan(0.56));
    expect(fullStart.r, 0);
    expect(fullStart.g, 0);
    expect(fullStart.b, 0);

    // A frame-monitor recommendation is allowed to disable optional motion,
    // never to repaint the sheet lighter.
    GlassPerformanceMonitor.optionalAnimations.value = false;
    await tester.pump();
    final Color afterMonitor = (await _decoration(tester)).color!;
    expect(afterMonitor, fullStart);
    GlassPerformanceMonitor.optionalAnimations.value = true;
  });
}
