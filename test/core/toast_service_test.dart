import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/services/toast_service.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/glass_toast.dart';

Widget _app({
  bool reduceMotion = false,
  GlobalKey<NavigatorState>? navigatorKey,
  bool observeRoutes = false,
}) {
  return MaterialApp(
    navigatorKey: navigatorKey,
    navigatorObservers: observeRoutes
        ? <NavigatorObserver>[ToastNavigatorObserver()]
        : const <NavigatorObserver>[],
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    theme: AppTheme.dark(const Locale('en')),
    builder: (BuildContext context, Widget? child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            child ?? const SizedBox.shrink(),
            const GlassToastHost(),
          ],
        ),
      );
    },
    home: const Scaffold(body: SizedBox.expand()),
  );
}

void main() {
  tearDown(toast.dismiss);

  testWidgets('success toasts auto-dismiss with the service timer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app());
    toast.success('Saved');
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2400));
    expect(find.text('Saved'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('error toasts stay for five seconds and offer a close button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app());
    toast.error('Could not save');
    await tester.pump();
    expect(find.text('Could not save'), findsOneWidget);
    expect(find.byIcon(CupertinoIcons.xmark), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 4800));
    expect(find.text('Could not save'), findsOneWidget);

    await tester.tap(find.byIcon(CupertinoIcons.xmark));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Could not save'), findsNothing);
  });

  testWidgets('error toasts also auto-dismiss after five seconds', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app());
    toast.error('Something failed');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 4900));
    expect(find.text('Something failed'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Something failed'), findsNothing);
  });

  testWidgets('a new toast replaces the old one instead of stacking', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app());
    toast.info('First message');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    toast.success('Second message');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('First message'), findsNothing);
    expect(find.text('Second message'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1900));
    expect(find.text('Second message'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Second message'), findsNothing);
  });

  testWidgets('auto-dismiss still works with animations disabled', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(reduceMotion: true));
    toast.success('Reduced motion');
    await tester.pump();
    expect(find.text('Reduced motion'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2600));
    expect(find.text('Reduced motion'), findsNothing);
  });

  testWidgets('a success toast shown after popping survives the route change', (
    WidgetTester tester,
  ) async {
    final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      _app(navigatorKey: navigatorKey, observeRoutes: true),
    );
    navigatorKey.currentState!.push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => Scaffold(
          body: TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              toast.success('Saved after pop');
            },
            child: const Text('Save'),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Save'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Saved after pop'), findsOneWidget);
    toast.dismiss();
    await tester.pump();
  });

  testWidgets('swiping the toast down dismisses it', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app());
    toast.success('Swipe away');
    await tester.pump();
    expect(find.text('Swipe away'), findsOneWidget);

    await tester.fling(find.text('Swipe away'), const Offset(0, 180), 1200);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Swipe away'), findsNothing);
  });

  testWidgets('route changes dismiss the visible toast', (
    WidgetTester tester,
  ) async {
    final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      _app(navigatorKey: navigatorKey, observeRoutes: true),
    );
    toast.success('Before navigation');
    await tester.pump();
    expect(find.text('Before navigation'), findsOneWidget);

    navigatorKey.currentState!.push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            const Scaffold(body: Text('Next route')),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Before navigation'), findsNothing);
    expect(find.text('Next route'), findsOneWidget);
  });

  testWidgets('action toasts offer their action and dismiss for 5 seconds', (
    WidgetTester tester,
  ) async {
    bool tapped = false;
    await tester.pumpWidget(_app());
    toast.action('Dose marked as taken', 'Undo', () => tapped = true);
    await tester.pump();
    expect(find.text('Dose marked as taken'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 4900));
    expect(find.text('Dose marked as taken'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Dose marked as taken'), findsNothing);
    expect(tapped, isFalse);
  });
}
