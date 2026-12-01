import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/services/notification_permissions_service.dart';

part 'notification_permissions.g.dart';

/// Live OS permission status for notification and exact-alarm controls.
@riverpod
Future<NotificationPermissionStatus> notificationPermissions(Ref ref) {
  return NotificationPermissionService.instance.status();
}
