import 'dart:io';
import 'dart:ui' as ui;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:drift/native.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/providers/app_providers.dart';
import 'package:medication_tracker/core/router/app_detail_routes.dart';
import 'package:medication_tracker/core/router/app_shell_routes.dart';
import 'package:medication_tracker/core/settings/app_settings.dart';
import 'package:medication_tracker/core/theme/app_theme.dart';
import 'package:medication_tracker/core/widgets/glass_config.dart';
import 'package:medication_tracker/data/database/app_database.dart';
import 'package:medication_tracker/data/repositories/dose_repository.dart';
import 'package:medication_tracker/data/repositories/medication_repository.dart';
import 'package:medication_tracker/domain/entities/dose.dart';
import 'package:medication_tracker/domain/entities/medication.dart';
import 'package:medication_tracker/domain/repositories/dose_repository.dart';
import 'package:medication_tracker/domain/repositories/medication_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GlobalKey _captureKey = GlobalKey();
final AppDatabase _db = AppDatabase(NativeDatabase.memory());

Future<void> _loadFont(String family, List<String> paths) async {
  final FontLoader loader = FontLoader(family);
  for (final String path in paths) {
    final Uint8List bytes = File(path).readAsBytesSync();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

Future<void> _capture(WidgetTester tester, String name) async {
  await tester.pump();
  await tester.runAsync(() async {
    final RenderRepaintBoundary boundary = tester
        .renderObject<RenderRepaintBoundary>(find.byKey(_captureKey));
    final ui.Image image = await boundary.toImage(pixelRatio: 3);
    final ByteData? data = await image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    File('app images/$name').writeAsBytesSync(data!.buffer.asUint8List());
  });
}

Medication _medication({
  required String name,
  required int accent,
  required int pills,
  int? visitId,
  int? endDays,
  List<MedicationPhase>? phases,
}) {
  final DateTime now = DateTime.now();
  return Medication(
    name: name,
    startDate: now.subtract(const Duration(days: 20)),
    endDate: endDays == null ? null : now.add(Duration(days: endDays)),
    status: MedicationStatus.active,
    scheduleType: MedicationScheduleType.fixed,
    times: const <int>[8 * 60, 20 * 60],
    pillsRemaining: pills,
    accentIndex: accent,
    notes: 'Take after food',
    visitId: visitId,
    phases:
        phases ??
        const <MedicationPhase>[
          MedicationPhase(dose: 7.5, unit: 'mg', durationDays: null),
        ],
    createdAt: now.subtract(const Duration(days: 20)),
    updatedAt: now,
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    debugDisableShadows = false;
    GlassConfig.configure(quality: GlassQuality.full);
    await _loadFont('PlusJakartaSans', <String>[
      'assets/fonts/PlusJakartaSans-Regular.ttf',
      'assets/fonts/PlusJakartaSans-Medium.ttf',
      'assets/fonts/PlusJakartaSans-SemiBold.ttf',
      'assets/fonts/PlusJakartaSans-Bold.ttf',
      'assets/fonts/PlusJakartaSans-ExtraBold.ttf',
    ]);
    await _loadFont('IBMPlexSansArabic', <String>[
      'assets/fonts/IBMPlexSansArabic-Regular.ttf',
      'assets/fonts/IBMPlexSansArabic-SemiBold.ttf',
      'assets/fonts/IBMPlexSansArabic-Bold.ttf',
    ]);
    await _loadFont('MaterialIcons', <String>[
      'D:/projects/.flutter_sdk/flutter/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
    ]);
    const String cupertino =
        'C:/Users/mostafa/AppData/Local/Pub/Cache/hosted/pub.dev/cupertino_icons-2.0.0/assets/CupertinoIcons.ttf';
    await _loadFont('packages/cupertino_icons/CupertinoIcons', <String>[
      cupertino,
    ]);
    await _loadFont('CupertinoIcons', <String>[cupertino]);
    const String simple =
        'C:/Users/mostafa/AppData/Local/Pub/Cache/hosted/pub.dev/simple_icons-16.23.0/fonts/SimpleIcons.ttf';
    await _loadFont('packages/simple_icons/SimpleIcons', <String>[simple]);
    await _loadFont('SimpleIcons', <String>[simple]);
  });

  tearDown(() {
    debugDisableShadows = true;
  });

  tearDownAll(() {
    debugDisableShadows = true;
    GlassConfig.configure(quality: GlassQuality.lite);
  });

  testWidgets('capture preview', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(top: 141, bottom: 102);
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues(<String, Object>{
      PrefsKeys.theme: 'dark',
      PrefsKeys.language: 'en',
      PrefsKeys.glassQuality: 'full',
      PrefsKeys.disclaimerAccepted: true,
      PrefsKeys.noticeVersion: kNoticeVersion,
      PrefsKeys.noticeAcceptedAt: DateTime(2026, 1, 1).toIso8601String(),
    });
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final SettingsStore store = SettingsStore(prefs);

    final MedicationRepository medications = MedicationRepositoryImpl(_db);
    final DoseRepository doses = DoseRepositoryImpl(_db);
    final int medId = await medications.save(
      _medication(name: 'Prednisone', accent: 0, pills: 18),
    );
    final Medication medication = (await medications.getById(medId))!;
    final DateTime now = DateTime.now();
    final DateTime day = DateTime(now.year, now.month, now.day);
    await doses.record(
      medication: medication,
      scheduledAt: DateTime(day.year, day.month, day.day, 8),
      status: DoseStatus.taken,
      dose: 7.5,
      unit: 'mg',
      actedAt: DateTime(day.year, day.month, day.day, 8, 5),
    );

    final GoRouter router = GoRouter(
      initialLocation: '/today',
      routes: <RouteBase>[buildAppShellRoute(), ...buildDetailRoutes()],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(_db),
          settingsStoreProvider.overrideWithValue(store),
        ],
        child: RepaintBoundary(
          key: _captureKey,
          child: MaterialApp.router(
            routerConfig: router,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.dark(const Locale('en')),
            darkTheme: AppTheme.dark(const Locale('en')),
            themeMode: ThemeMode.dark,
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));
    });
    await tester.pump();
    for (int frame = 0; frame < 8; frame++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
    await _capture(tester, '_preview-today.png');
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
    debugDisableShadows = true;
  });
}
