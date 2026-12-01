// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_permissions.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Live OS permission status for notification and exact-alarm controls.

@ProviderFor(notificationPermissions)
final notificationPermissionsProvider = NotificationPermissionsProvider._();

/// Live OS permission status for notification and exact-alarm controls.

final class NotificationPermissionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<NotificationPermissionStatus>,
          NotificationPermissionStatus,
          FutureOr<NotificationPermissionStatus>
        >
    with
        $FutureModifier<NotificationPermissionStatus>,
        $FutureProvider<NotificationPermissionStatus> {
  /// Live OS permission status for notification and exact-alarm controls.
  NotificationPermissionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationPermissionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationPermissionsHash();

  @$internal
  @override
  $FutureProviderElement<NotificationPermissionStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NotificationPermissionStatus> create(Ref ref) {
    return notificationPermissions(ref);
  }
}

String _$notificationPermissionsHash() =>
    r'fec387403461bb2916ca5b43bdada39fed2aed11';
