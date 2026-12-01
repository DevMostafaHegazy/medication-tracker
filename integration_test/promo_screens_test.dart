import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:medication_tracker/app.dart';
import 'package:medication_tracker/core/router/app_router.dart';

import 'support/promo_seed.dart';

/// Screenshot-only entrypoint. It is never imported by the app.
void main() {
  final IntegrationTestWidgetsFlutterBinding binding =
      IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture promo screenshots', (WidgetTester tester) async {
    await binding.convertFlutterSurfaceToImage();
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    const bool arabic = bool.fromEnvironment('PROMO_AR');
    final PromoFixture fixture = await PromoSeed.create(
      language: arabic ? 'ar' : 'en',
    );
    addTearDown(fixture.dispose);

    Future<void> shot(String name) {
      return binding.takeScreenshot(arabic ? 'ar/$name' : name);
    }

    await tester.pumpWidget(
      fixture.scope(
        clock: () => promoFixedNow,
        child: const MedicationTrackerApp(),
      ),
    );
    await _settle(tester);

    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(MedicationTrackerApp)),
    );
    final double dpr = tester.view.devicePixelRatio;
    final Size logicalSize =
        tester.view.physicalSize / dpr;
    debugPrint(
      'PROMO view physical=${tester.view.physicalSize} dpr=$dpr '
      'logical=$logicalSize padding=${tester.view.padding}',
    );

    // 1. Today, collapsed sheet.
    await _settle(tester);
    await shot('today');

    // 2. Doctors, expanded sheet so every doctor row is visible.
    container.read(appRouterProvider).go('/records');
    await _settle(tester);
    await tester.tapAt(
      Offset(logicalSize.width / 2, logicalSize.height * 0.60 + 16),
    );
    await _settle(tester);
    await shot('doctors');

    // 3. Prednisolone details with the full taper timeline.
    container.read(appRouterProvider).go(
      '/medications/${fixture.prednisoloneId}',
    );
    await _settle(tester);
    await shot('taper');

    expect(tester.takeException(), isNull);
  });
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  for (int i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 250));
  }
  await tester.pump(const Duration(seconds: 2));
  await tester.pump();
}
