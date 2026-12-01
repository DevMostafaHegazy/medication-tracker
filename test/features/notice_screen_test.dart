import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/providers/app_providers.dart';
import 'package:medication_tracker/core/settings/app_settings.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/press_scale.dart';
import 'package:medication_tracker/features/onboarding/presentation/disclaimer_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'acceptance is disabled until the notice is scrolled to the end',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final SettingsStore store = SettingsStore(prefs);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [settingsStoreProvider.overrideWithValue(store)],
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            theme: AppTheme.light(const Locale('en')),
            home: const DisclaimerScreen(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();

      PressScale button() {
        return tester.widget<PressScale>(
          find
              .ancestor(
                of: find.text('I understand and accept'),
                matching: find.byType(PressScale),
              )
              .first,
        );
      }

      expect(button().onTap, isNull);

      final ScrollableState scrollable = tester.state<ScrollableState>(
        find.byType(Scrollable).first,
      );
      scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
      await tester.pump();
      await tester.pump();

      expect(button().onTap, isNotNull);
      await tester.pump(const Duration(milliseconds: 260));
      expect(find.text('Scroll to the end to continue'), findsNothing);
    },
  );
}
