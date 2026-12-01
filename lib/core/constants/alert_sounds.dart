import 'package:flutter/foundation.dart';

/// How a registered alert sound is delivered on each platform.
enum AlertSoundKind {
  /// A WAV bundled with the app for Android and iOS.
  bundled,

  /// The phone's own default notification tone.
  system,

  /// No tone; vibration only (Android only).
  vibrationOnly,
}

/// One selectable dose-alert sound.
///
/// Adding a new tone requires only three steps: drop the WAV into
/// `assets/sounds/`, add the matching Android `res/raw` resource (and the iOS
/// bundle copy), then add one entry to [AlertSounds.all].
@immutable
class AlertSound {
  const AlertSound({
    required this.id,
    required this.kind,
    required this.labelKey,
    this.rawResource,
    this.iosFile,
    this.assetPath,
  });

  /// Stable preferences and channel identifier. Lowercase, no spaces.
  final String id;

  final AlertSoundKind kind;

  /// ARB key used by the presentation layer for the localized label.
  final String labelKey;

  /// Android `res/raw` resource name without the extension.
  final String? rawResource;

  /// iOS bundle file name, or null for the system default tone.
  final String? iosFile;

  /// Flutter asset path used for the one-time in-app preview.
  final String? assetPath;

  bool get isBundled => kind == AlertSoundKind.bundled;

  bool get canPreview => assetPath != null;

  /// Vibration-only has no sound; the system option uses no custom sound.
  bool get playSound => kind != AlertSoundKind.vibrationOnly;
}

/// The single registry of alert tones shown in Settings.
abstract final class AlertSounds {
  static const AlertSound polite = AlertSound(
    id: 'polite',
    kind: AlertSoundKind.bundled,
    labelKey: 'alertSoundPolite',
    rawResource: 'polite',
    iosFile: 'polite.wav',
    assetPath: 'assets/sounds/polite.wav',
  );

  static const AlertSound system = AlertSound(
    id: 'system',
    kind: AlertSoundKind.system,
    labelKey: 'alertSoundSystem',
  );

  static const AlertSound vibration = AlertSound(
    id: 'vibration',
    kind: AlertSoundKind.vibrationOnly,
    labelKey: 'alertSoundVibration',
  );

  static const AlertSound defaultSound = polite;

  static const List<AlertSound> all = <AlertSound>[polite, system, vibration];

  static AlertSound byId(String? id) {
    return all.firstWhere(
      (AlertSound sound) => sound.id == id,
      orElse: () => defaultSound,
    );
  }

  /// iOS hides the vibration-only option because it cannot suppress an
  /// incoming notification's sound per delivery.
  static List<AlertSound> forPlatform(TargetPlatform platform) {
    if (platform == TargetPlatform.android) return all;
    return const <AlertSound>[polite, system];
  }
}
