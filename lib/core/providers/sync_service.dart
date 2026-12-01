import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/settings/providers/settings_controller.dart';
import '../l10n/l10n.dart';
import '../services/alert_settings_change.dart';
import '../services/home_widget_service.dart';
import '../services/notification_scheduler.dart';
import '../services/notification_permissions_service.dart';
import '../services/notification_service.dart';
import '../settings/app_settings.dart';
import 'app_providers.dart';

part 'sync_service.g.dart';

/// Keeps reminders and the home widget aligned with edits and app launches.
@Riverpod(keepAlive: true)
SyncService syncService(Ref ref) => SyncService(ref);

/// Application-level coordinator for notification and widget side effects.
class SyncService {
  SyncService(this._ref);

  final Ref _ref;

  Future<void> sync({bool checkRefills = true}) async {
    final AppSettings settings = _ref.read(settingsControllerProvider);
    try {
      final AppLocalizations l10n = lookupAppLocalizations(settings.locale);
      await NotificationService.instance.initialize(
        l10n: l10n,
        alertSound: settings.alertSound,
        vibrate: settings.alertVibrate,
      );
      await NotificationScheduler(
        _ref.read(databaseProvider),
        settings,
      ).sync(checkRefills: checkRefills);
    } on Exception {
      // A reminder failure must never roll back a medication record.
    }
    try {
      await HomeWidgetService.update(_ref.read(databaseProvider), settings);
    } on Exception {
      // Widget rendering is best-effort and independent of reminders.
    }
  }

  /// Rebuilds the sound/vibration channel, then reschedules every pending
  /// alert so it targets the new channel.
  Future<void> applyAlertSettings() async {
    final AppSettings settings = _ref.read(settingsControllerProvider);
    final AppLocalizations l10n = lookupAppLocalizations(settings.locale);
    try {
      await AlertSettingsChange(
        rebuildChannels: () => NotificationService.instance.initialize(
          l10n: l10n,
          alertSound: settings.alertSound,
          vibrate: settings.alertVibrate,
        ),
        reschedule: () => NotificationScheduler(
          _ref.read(databaseProvider),
          settings,
        ).sync(checkRefills: false),
      ).apply();
    } on Exception {
      // The settings are already saved; the next lifecycle sync retries.
    }
  }

  Future<NotificationPermissionStatus> requestPermissions() async {
    final NotificationPermissionStatus status =
        await NotificationPermissionService.instance.request();
    await sync(checkRefills: false);
    return status;
  }
}
