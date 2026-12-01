import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/l10n/l10n.dart';
import 'core/providers/app_providers.dart';
import 'core/services/display_refresh_service.dart';
import 'core/services/notification_action_handler.dart';
import 'core/services/notification_service.dart';
import 'core/settings/app_settings.dart';
import 'core/widgets/glass_container.dart';
import 'core/widgets/pill_3d.dart';
import 'data/database/app_database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Resample pointer events to the display refresh rate for smoother drags.
  GestureBinding.instance.resamplingEnabled = true;
  // Resampling is cheap on low-end phones only when animations are lean; the
  // lite glass tier remains the default regardless of core count.
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  final SettingsStore settingsStore = SettingsStore(preferences);
  await settingsStore.ensureAlertDefaults();
  final AppSettings settings = settingsStore.read();
  GlassConfig.configure(
    quality: settings.glassQuality,
    reduceTransparency: settings.reduceTransparency,
  );
  GlassPerformanceMonitor.start(
    recommend: () async {
      await preferences.setBool(PrefsKeys.recommendReducedMotion, true);
    },
  );
  unawaited(
    DisplayRefreshService.apply(
      quality: settings.glassQuality,
      mode: settings.refreshRate,
    ),
  );
  // Rasterise the hero pill before the first frame so its entrance only moves
  // an image. Device pixel ratio is available once the binding exists.
  PillRasterCache.warmUp(
    pixelRatio:
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio,
  );
  final AppDatabase database = await openAppDatabase();
  final AppLocalizations l10n = lookupAppLocalizations(settings.locale);
  try {
    await NotificationService.instance.initialize(
      l10n: l10n,
      alertSound: settings.alertSound,
      vibrate: settings.alertVibrate,
      onForegroundResponse: notificationActionForeground,
      onBackgroundResponse: notificationActionBackgroundEntry,
    );
    final NotificationAppLaunchDetails? launch = await NotificationService
        .instance
        .plugin
        .getNotificationAppLaunchDetails();
    final NotificationResponse? response = launch?.notificationResponse;
    if ((launch?.didNotificationLaunchApp ?? false) && response != null) {
      if (response.actionId == null) {
        unawaited(handleNotificationTap(response));
      } else {
        unawaited(handleNotificationAction(response));
      }
    }
  } on Exception {
    // The app remains fully usable if local notifications cannot initialize.
  }
  runApp(
    ProviderScope(
      overrides: [
        settingsStoreProvider.overrideWithValue(settingsStore),
        databaseProvider.overrideWithValue(database),
      ],
      child: const MedicationTrackerApp(),
    ),
  );
}
