import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/constants/alert_sounds.dart';
import 'package:medication_tracker/core/settings/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'glass, animation, and refresh defaults are cheap and persistent',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final SettingsStore store = SettingsStore(prefs);
      final AppSettings defaults = store.read();
      expect(defaults.glassQuality, GlassQuality.lite);
      expect(defaults.animations, AnimationMode.full);
      expect(defaults.refreshRate, RefreshRateMode.auto);
      expect(defaults.alertSoundId, 'polite');
      expect(defaults.alertKeepRinging, isTrue);
      expect(defaults.alertVibrate, isTrue);

      await store.write(
        defaults.copyWith(
          glassQuality: GlassQuality.full,
          animations: AnimationMode.reduced,
          refreshRate: RefreshRateMode.sixty,
          alertSoundId: 'system',
          alertKeepRinging: false,
          alertVibrate: false,
        ),
      );
      expect(prefs.getString(PrefsKeys.glassQuality), 'full');
      expect(prefs.getString(PrefsKeys.animations), 'reduced');
      expect(prefs.getString(PrefsKeys.maxRefreshRate), 'sixty');
      expect(prefs.getString(PrefsKeys.alertSound), 'system');
      expect(prefs.getBool(PrefsKeys.alertKeepRinging), isFalse);
      expect(prefs.getBool(PrefsKeys.alertVibrate), isFalse);

      final AppSettings reread = SettingsStore(prefs).read();
      expect(reread.glassQuality, GlassQuality.full);
      expect(reread.animations, AnimationMode.reduced);
      expect(reread.refreshRate, RefreshRateMode.sixty);
      expect(reread.alertSoundId, 'system');
      expect(reread.alertKeepRinging, isFalse);
      expect(reread.alertVibrate, isFalse);
    },
  );

  test(
    'alert settings migrate silently to polite, persistent, vibrate',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final AppSettings settings = SettingsStore(prefs).read();
      expect(settings.alertSound, AlertSounds.polite);
      expect(settings.alertKeepRinging, isTrue);
      expect(settings.alertVibrate, isTrue);

      await SettingsStore(prefs).ensureAlertDefaults();
      expect(prefs.getString(PrefsKeys.alertSound), 'polite');
      expect(prefs.getBool(PrefsKeys.alertKeepRinging), isTrue);
      expect(prefs.getBool(PrefsKeys.alertVibrate), isTrue);
    },
  );

  test(
    'unknown stored alert sound falls back to the registry default',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        PrefsKeys.alertSound: 'removed-tone',
      });
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      expect(SettingsStore(prefs).read().alertSoundId, 'polite');
    },
  );

  test(
    'monitor recommendation applies next launch but explicit choice wins',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        PrefsKeys.recommendReducedMotion: true,
      });
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final SettingsStore store = SettingsStore(prefs);
      expect(store.read().animations, AnimationMode.reduced);

      await prefs.setString(PrefsKeys.animations, 'full');
      expect(store.read().animations, AnimationMode.full);

      await store.write(store.read());
      expect(prefs.getBool(PrefsKeys.recommendReducedMotion), isNull);
    },
  );
}
