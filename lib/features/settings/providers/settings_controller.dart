import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/settings/app_settings.dart';

part 'settings_controller.g.dart';

/// Single source of truth for persisted app settings.
@Riverpod(keepAlive: true)
class SettingsController extends _$SettingsController {
  @override
  AppSettings build() {
    return ref.watch(settingsStoreProvider).read();
  }

  Future<void> acceptDisclaimer() => _update(
    state.copyWith(
      disclaimerAccepted: true,
      noticeVersion: kNoticeVersion,
      noticeAcceptedAt: DateTime.now(),
    ),
  );

  Future<void> setTheme(AppThemePreference preference) =>
      _update(state.copyWith(themePreference: preference));

  Future<void> setLocale(Locale locale) =>
      _update(state.copyWith(locale: locale));

  Future<void> setLargeText(bool enabled) =>
      _update(state.copyWith(largeText: enabled));

  Future<void> setHideNotificationNames(bool enabled) =>
      _update(state.copyWith(hideNotificationNames: enabled));

  Future<void> setAppLock(bool enabled) =>
      _update(state.copyWith(appLock: enabled));

  Future<void> setReduceTransparency(bool enabled) =>
      _update(state.copyWith(reduceTransparency: enabled));

  Future<void> setGlassQuality(GlassQuality quality) =>
      _update(state.copyWith(glassQuality: quality));

  Future<void> setAnimations(AnimationMode mode) =>
      _update(state.copyWith(animations: mode));

  Future<void> setRefreshRate(RefreshRateMode mode) =>
      _update(state.copyWith(refreshRate: mode));

  Future<void> setAlertSound(String id) =>
      _update(state.copyWith(alertSoundId: id));

  Future<void> setAlertKeepRinging(bool enabled) =>
      _update(state.copyWith(alertKeepRinging: enabled));

  Future<void> setAlertVibrate(bool enabled) =>
      _update(state.copyWith(alertVibrate: enabled));

  Future<void> _update(AppSettings next) async {
    state = next;
    await ref.read(settingsStoreProvider).write(next);
  }
}
