import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../constants/alert_sounds.dart';
import '../l10n/l10n.dart';
import 'alert_ids.dart' as ids;
import 'notification_channels.dart';
import 'notification_details_factory.dart';
import 'notification_initialization.dart';
import 'notification_permissions_service.dart';

export 'notification_permissions_service.dart'
    show NotificationPermissionStatus;

/// Platform boundary for local notifications. Has no database dependency.
class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static Future<void>? _dateFormatting;
  bool _initialized = false;
  bool _exactMode = true;
  String? _languageCode;
  DidReceiveNotificationResponseCallback? _foregroundResponse;
  DidReceiveBackgroundNotificationResponseCallback? _backgroundResponse;

  FlutterLocalNotificationsPlugin get plugin => _plugin;

  Future<void> initialize({
    required AppLocalizations l10n,
    AlertSound alertSound = AlertSounds.defaultSound,
    bool vibrate = true,
    DidReceiveNotificationResponseCallback? onForegroundResponse,
    DidReceiveBackgroundNotificationResponseCallback? onBackgroundResponse,
  }) async {
    tz_data.initializeTimeZones();
    _dateFormatting ??= initializeDateFormatting();
    await _dateFormatting;
    await _configureLocalTimeZone();
    _foregroundResponse ??= onForegroundResponse;
    _backgroundResponse ??= onBackgroundResponse;
    final bool languageChanged =
        _languageCode != null && _languageCode != l10n.localeName;
    if (_initialized) {
      await configureNotificationChannels(
        _plugin,
        l10n,
        sound: alertSound,
        vibrate: vibrate,
      );
      if (languageChanged && defaultTargetPlatform == TargetPlatform.iOS) {
        await _plugin.initialize(
          settings: buildNotificationInitializationSettings(l10n),
          onDidReceiveNotificationResponse: _foregroundResponse,
          onDidReceiveBackgroundNotificationResponse: _backgroundResponse,
        );
      }
      _languageCode = l10n.localeName;
      _exactMode = await NotificationPermissionService.instance
          .canScheduleExact();
      return;
    }
    await _plugin.initialize(
      settings: buildNotificationInitializationSettings(l10n),
      onDidReceiveNotificationResponse: _foregroundResponse,
      onDidReceiveBackgroundNotificationResponse: _backgroundResponse,
    );
    _initialized = true;
    _languageCode = l10n.localeName;
    await configureNotificationChannels(
      _plugin,
      l10n,
      sound: alertSound,
      vibrate: vibrate,
    );
    _exactMode = await NotificationPermissionService.instance
        .canScheduleExact();
  }

  Future<void> _configureLocalTimeZone() async {
    try {
      final TimezoneInfo info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } on Exception {
      // Keep the timezone package's fallback when the platform lookup fails.
    }
  }

  /// Idempotent channel reconciliation used before every reschedule.
  Future<void> configureDoseChannel({
    required AppLocalizations l10n,
    required AlertSound sound,
    required bool vibrate,
  }) async {
    await configureNotificationChannels(
      _plugin,
      l10n,
      sound: sound,
      vibrate: vibrate,
    );
  }

  Future<void> prepareBackground({required AppLocalizations l10n}) async {
    tz_data.initializeTimeZones();
    _dateFormatting ??= initializeDateFormatting();
    await _dateFormatting;
    await _configureLocalTimeZone();
    _exactMode = await NotificationPermissionService.instance
        .canScheduleExact();
  }

  Future<void> scheduleDose({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    required String payload,
    required AppLocalizations l10n,
    required bool hideName,
    required String channelId,
    required AlertSound sound,
    required bool persistent,
    required bool insistent,
    required bool vibrate,
    required Duration? timeoutAfter,
    required String doseKey,
  }) async {
    if (!at.isAfter(DateTime.now())) return;
    await _schedule(
      id: id,
      at: at,
      title: title,
      body: body,
      payload: payload,
      details: NotificationDetailsFactory.dose(
        l10n: l10n,
        hideName: hideName,
        channelId: channelId,
        sound: sound,
        persistent: persistent,
        insistent: insistent,
        vibrate: vibrate,
        timeoutAfter: timeoutAfter,
        doseKey: doseKey,
      ),
    );
  }

  Future<void> scheduleVisit({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    required String payload,
    required AppLocalizations l10n,
  }) async {
    if (!at.isAfter(DateTime.now())) return;
    final NotificationDetails details = NotificationDetailsFactory.visit(l10n);
    await _schedule(
      id: id,
      at: at,
      title: title,
      body: body,
      payload: payload,
      details: details,
    );
  }

  Future<void> _schedule({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    required String payload,
    required NotificationDetails details,
  }) async {
    final tz.TZDateTime scheduled = tz.TZDateTime.from(at, tz.local);
    final AndroidScheduleMode mode = _exactMode
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
    try {
      await _plugin.zonedSchedule(
        id: id,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: mode,
        title: title,
        body: body,
        payload: payload,
      );
    } on Exception {
      await _plugin.zonedSchedule(
        id: id,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: title,
        body: body,
        payload: payload,
      );
    }
  }

  /// Cancels the main alert, every follow-up slot, and the snooze alert.
  Future<void> cancelDoseAlerts(String doseKey) {
    return ids.cancelDoseAlerts(
      doseKey,
      cancel: (int id) => _plugin.cancel(id: id),
    );
  }

  Future<void> cancelDose(int baseId) async {
    for (int offset = 0; offset <= 4; offset++) {
      await _plugin.cancel(id: baseId + offset);
    }
  }

  Future<void> cancelAllScheduled() async {
    await _plugin.cancelAllPendingNotifications();
  }

  Future<int> pendingCount() async {
    return (await _plugin.pendingNotificationRequests()).length;
  }
}
