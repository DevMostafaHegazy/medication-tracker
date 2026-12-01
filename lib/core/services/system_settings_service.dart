import 'package:flutter/services.dart';

/// Opens platform settings pages that Flutter cannot navigate to directly.
class SystemSettingsService {
  static const MethodChannel _channel = MethodChannel(
    'com.medtracker.medication_tracker/settings',
  );

  Future<void> openNotificationSettings() async {
    try {
      await _channel.invokeMethod<void>('openNotificationSettings');
    } on PlatformException {
      await openAppSettings();
    } on MissingPluginException {
      // A platform-specific settings page is optional.
    }
  }

  Future<void> openBatterySettings() async {
    try {
      await _channel.invokeMethod<void>('openBatterySettings');
    } on PlatformException {
      await openAppSettings();
    } on MissingPluginException {
      // A platform-specific settings page is optional.
    }
  }

  Future<void> openAppSettings() async {
    try {
      await _channel.invokeMethod<void>('openAppSettings');
    } on MissingPluginException {
      // A platform-specific settings page is optional.
    }
  }
}
