import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/alert_sounds.dart';

/// Bump this when the first-launch notice changes materially. Stored with the
/// acceptance timestamp so an updated notice must be accepted again.
const int kNoticeVersion = 1;

/// Persisted preferences keys, centralized for app and background isolates.
abstract final class PrefsKeys {
  static const String disclaimerAccepted = 'disclaimer_accepted';
  static const String noticeVersion = 'notice_version';
  static const String noticeAcceptedAt = 'notice_accepted_at';
  static const String theme = 'theme_mode';
  static const String language = 'language_code';
  static const String largeText = 'large_text';
  static const String appLock = 'app_lock';
  static const String hideNotificationNames = 'hide_notification_names';
  static const String reduceTransparency = 'reduce_transparency';
  static const String glassQuality = 'glass_quality';
  static const String animations = 'animations';
  static const String maxRefreshRate = 'max_refresh_rate';
  static const String recommendReducedMotion = 'recommend_reduced_motion';
  static const String sheetHintShown = 'sheet_hint_shown';
  static const String alertSound = 'alert_sound';
  static const String alertKeepRinging = 'alert_keep_ringing';
  static const String alertVibrate = 'alert_vibrate';
}

/// Which glass rendering tier is used for the whole session.
///
/// Lite is the default: no BackdropFilter, but the same dark tint, edge, and
/// top wash as Full. The tier is a user choice, never a runtime performance
/// fallback.
enum GlassQuality { lite, full }

/// Full animations or the reduced choreography used for accessibility and
/// older phones.
enum AnimationMode { full, reduced }

/// Display refresh preference. Auto only requests a high rate in Full glass
/// mode; 60Hz caps powerful displays.
enum RefreshRateMode { auto, sixty }

/// Theme preference that survives app restarts.
enum AppThemePreference { system, light, dark }

/// Immutable settings snapshot used by the widget tree and background work.
@immutable
class AppSettings {
  const AppSettings({
    required this.disclaimerAccepted,
    this.noticeVersion = 0,
    this.noticeAcceptedAt,
    required this.themePreference,
    required this.locale,
    required this.largeText,
    required this.appLock,
    required this.hideNotificationNames,
    required this.reduceTransparency,
    this.glassQuality = GlassQuality.lite,
    this.animations = AnimationMode.full,
    this.refreshRate = RefreshRateMode.auto,
    this.alertSoundId = 'polite',
    this.alertKeepRinging = true,
    this.alertVibrate = true,
  });

  final bool disclaimerAccepted;

  /// Version of the notice the current acceptance applies to.
  final int noticeVersion;

  /// When the current notice version was accepted.
  final DateTime? noticeAcceptedAt;

  /// The user accepted the notice version this build requires.
  bool get noticeAccepted =>
      disclaimerAccepted && noticeVersion >= kNoticeVersion;

  final AppThemePreference themePreference;
  final Locale locale;
  final bool largeText;
  final bool appLock;
  final bool hideNotificationNames;
  final bool reduceTransparency;
  final GlassQuality glassQuality;
  final AnimationMode animations;
  final RefreshRateMode refreshRate;

  /// Registry id of the selected alert tone.
  final String alertSoundId;

  /// Repeat the alert until the patient responds.
  final bool alertKeepRinging;

  /// Vibrate with dose alerts.
  final bool alertVibrate;

  AlertSound get alertSound => AlertSounds.byId(alertSoundId);

  ThemeMode get themeMode {
    return switch (themePreference) {
      AppThemePreference.system => ThemeMode.system,
      AppThemePreference.light => ThemeMode.light,
      AppThemePreference.dark => ThemeMode.dark,
    };
  }

  AppSettings copyWith({
    bool? disclaimerAccepted,
    int? noticeVersion,
    DateTime? noticeAcceptedAt,
    AppThemePreference? themePreference,
    Locale? locale,
    bool? largeText,
    bool? appLock,
    bool? hideNotificationNames,
    bool? reduceTransparency,
    GlassQuality? glassQuality,
    AnimationMode? animations,
    RefreshRateMode? refreshRate,
    String? alertSoundId,
    bool? alertKeepRinging,
    bool? alertVibrate,
  }) {
    return AppSettings(
      disclaimerAccepted: disclaimerAccepted ?? this.disclaimerAccepted,
      noticeVersion: noticeVersion ?? this.noticeVersion,
      noticeAcceptedAt: noticeAcceptedAt ?? this.noticeAcceptedAt,
      themePreference: themePreference ?? this.themePreference,
      locale: locale ?? this.locale,
      largeText: largeText ?? this.largeText,
      appLock: appLock ?? this.appLock,
      hideNotificationNames:
          hideNotificationNames ?? this.hideNotificationNames,
      reduceTransparency: reduceTransparency ?? this.reduceTransparency,
      glassQuality: glassQuality ?? this.glassQuality,
      animations: animations ?? this.animations,
      refreshRate: refreshRate ?? this.refreshRate,
      alertSoundId: alertSoundId ?? this.alertSoundId,
      alertKeepRinging: alertKeepRinging ?? this.alertKeepRinging,
      alertVibrate: alertVibrate ?? this.alertVibrate,
    );
  }
}

/// Reads and writes settings through SharedPreferences.
class SettingsStore {
  SettingsStore(this._prefs);

  final SharedPreferences _prefs;

  AppSettings read() {
    final String? storedTheme = _prefs.getString(PrefsKeys.theme);
    final String? storedLanguage = _prefs.getString(PrefsKeys.language);
    final String defaultCode = Platform.localeName.startsWith('ar')
        ? 'ar'
        : 'en';
    final String code = storedLanguage == 'ar' || storedLanguage == 'en'
        ? storedLanguage!
        : defaultCode;
    final String? storedGlass = _prefs.getString(PrefsKeys.glassQuality);
    final String? storedAnimations = _prefs.getString(PrefsKeys.animations);
    final String? storedRefresh = _prefs.getString(PrefsKeys.maxRefreshRate);
    final bool recommendedReduced =
        _prefs.getBool(PrefsKeys.recommendReducedMotion) ?? false;
    return AppSettings(
      disclaimerAccepted: _prefs.getBool(PrefsKeys.disclaimerAccepted) ?? false,
      noticeVersion: _prefs.getInt(PrefsKeys.noticeVersion) ?? 0,
      noticeAcceptedAt: DateTime.tryParse(
        _prefs.getString(PrefsKeys.noticeAcceptedAt) ?? '',
      ),
      themePreference: switch (storedTheme) {
        'light' => AppThemePreference.light,
        'dark' => AppThemePreference.dark,
        _ => AppThemePreference.system,
      },
      locale: Locale(code),
      largeText: _prefs.getBool(PrefsKeys.largeText) ?? false,
      appLock: _prefs.getBool(PrefsKeys.appLock) ?? false,
      hideNotificationNames:
          _prefs.getBool(PrefsKeys.hideNotificationNames) ?? false,
      reduceTransparency: _prefs.getBool(PrefsKeys.reduceTransparency) ?? false,
      glassQuality: storedGlass == 'full'
          ? GlassQuality.full
          : GlassQuality.lite,
      animations: switch (storedAnimations) {
        'full' => AnimationMode.full,
        'reduced' => AnimationMode.reduced,
        // A monitor recommendation can apply once on the next launch. An
        // explicit choice always wins, and settings writes clear it.
        _ => recommendedReduced ? AnimationMode.reduced : AnimationMode.full,
      },
      refreshRate: storedRefresh == 'sixty'
          ? RefreshRateMode.sixty
          : RefreshRateMode.auto,
      alertSoundId: AlertSounds.byId(_prefs.getString(PrefsKeys.alertSound)).id,
      alertKeepRinging: _prefs.getBool(PrefsKeys.alertKeepRinging) ?? true,
      alertVibrate: _prefs.getBool(PrefsKeys.alertVibrate) ?? true,
    );
  }

  /// First launch after the alert-sound update gets the new default silently.
  /// Only these three keys are touched, so unrelated preferences stay intact.
  Future<void> ensureAlertDefaults() async {
    if (_prefs.getString(PrefsKeys.alertSound) == null) {
      await _prefs.setString(PrefsKeys.alertSound, AlertSounds.defaultSound.id);
    }
    if (_prefs.getBool(PrefsKeys.alertKeepRinging) == null) {
      await _prefs.setBool(PrefsKeys.alertKeepRinging, true);
    }
    if (_prefs.getBool(PrefsKeys.alertVibrate) == null) {
      await _prefs.setBool(PrefsKeys.alertVibrate, true);
    }
  }

  Future<void> write(AppSettings settings) async {
    await _prefs.setBool(
      PrefsKeys.disclaimerAccepted,
      settings.disclaimerAccepted,
    );
    await _prefs.setInt(PrefsKeys.noticeVersion, settings.noticeVersion);
    final DateTime? acceptedAt = settings.noticeAcceptedAt;
    if (acceptedAt == null) {
      await _prefs.remove(PrefsKeys.noticeAcceptedAt);
    } else {
      await _prefs.setString(
        PrefsKeys.noticeAcceptedAt,
        acceptedAt.toIso8601String(),
      );
    }
    await _prefs.setString(PrefsKeys.theme, settings.themePreference.name);
    await _prefs.setString(PrefsKeys.language, settings.locale.languageCode);
    await _prefs.setBool(PrefsKeys.largeText, settings.largeText);
    await _prefs.setBool(PrefsKeys.appLock, settings.appLock);
    await _prefs.setBool(
      PrefsKeys.hideNotificationNames,
      settings.hideNotificationNames,
    );
    await _prefs.setBool(
      PrefsKeys.reduceTransparency,
      settings.reduceTransparency,
    );
    await _prefs.setString(PrefsKeys.glassQuality, settings.glassQuality.name);
    await _prefs.setString(PrefsKeys.animations, settings.animations.name);
    await _prefs.setString(
      PrefsKeys.maxRefreshRate,
      settings.refreshRate == RefreshRateMode.sixty ? 'sixty' : 'auto',
    );
    await _prefs.setString(PrefsKeys.alertSound, settings.alertSoundId);
    await _prefs.setBool(PrefsKeys.alertKeepRinging, settings.alertKeepRinging);
    await _prefs.setBool(PrefsKeys.alertVibrate, settings.alertVibrate);
    await _prefs.remove(PrefsKeys.recommendReducedMotion);
  }
}
