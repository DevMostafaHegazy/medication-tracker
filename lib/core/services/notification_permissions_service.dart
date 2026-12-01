import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Immutable result of checking OS notification permissions.
class NotificationPermissionStatus {
  const NotificationPermissionStatus({
    required this.notificationsAllowed,
    required this.exactAlarmsAllowed,
    required this.supported,
  });

  final bool notificationsAllowed;
  final bool exactAlarmsAllowed;
  final bool supported;
}

/// Permission checks and requests kept separate from scheduling concerns.
class NotificationPermissionService {
  NotificationPermissionService._();

  static final NotificationPermissionService instance =
      NotificationPermissionService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  AndroidFlutterLocalNotificationsPlugin? get _android {
    return _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
  }

  IOSFlutterLocalNotificationsPlugin? get _ios {
    return _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
  }

  Future<bool> canScheduleExact() async {
    final AndroidFlutterLocalNotificationsPlugin? android = _android;
    if (android == null) return true;
    try {
      return await android.canScheduleExactNotifications() ?? true;
    } on Exception {
      return true;
    }
  }

  Future<NotificationPermissionStatus> status() async {
    final AndroidFlutterLocalNotificationsPlugin? android = _android;
    if (android != null) {
      final bool notifications =
          await android.areNotificationsEnabled() ?? false;
      return NotificationPermissionStatus(
        notificationsAllowed: notifications,
        exactAlarmsAllowed: await canScheduleExact(),
        supported: true,
      );
    }
    final IOSFlutterLocalNotificationsPlugin? ios = _ios;
    if (ios != null) {
      final NotificationsEnabledOptions? options = await ios.checkPermissions();
      return NotificationPermissionStatus(
        notificationsAllowed: options?.isEnabled ?? false,
        exactAlarmsAllowed: true,
        supported: true,
      );
    }
    return const NotificationPermissionStatus(
      notificationsAllowed: false,
      exactAlarmsAllowed: false,
      supported: false,
    );
  }

  Future<NotificationPermissionStatus> request() async {
    final AndroidFlutterLocalNotificationsPlugin? android = _android;
    if (android != null) {
      await android.requestNotificationsPermission();
      await android.requestExactAlarmsPermission();
    } else {
      await _ios?.requestPermissions(alert: true, badge: false, sound: true);
    }
    return status();
  }
}
