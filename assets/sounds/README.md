# Alert sounds

## Polite (default)

`polite.wav` is the bundled dose-alert tone.

- Source: "Polite" from [Notifications](https://github.com/akx/Notifications) by akx.
- License: dual licensed CC BY 3.0 / CC0, used here under CC0.
- File: 2.000 s, 44,100 Hz, mono, 16-bit PCM.
- The untouched download is kept at `source/polite_original.wav`.
- Android uses `android/app/src/main/res/raw/polite.wav`.
- iOS bundles `ios/Runner/polite.wav` in the Runner target resources.
- Flutter includes this directory for the one-time Settings preview.

The tone is exactly 2.0 seconds, which leaves a clear gap when Android repeats
it. If a future source tone is shorter than 1.5 seconds, run:

```sh
dart run tool/prepare_alert_sound.dart
```

The helper pads it with silence to exactly 2.0 seconds. Copy the generated
`polite.wav` (or a new tone) to Android `res/raw` and the iOS Runner bundle.

## How to add an alert sound

1. Drop the WAV into `assets/sounds/` (2.0 seconds is ideal), copy it to
   `android/app/src/main/res/raw/<name>.wav`, and add the same file to the iOS
   Runner target's Copy Bundle Resources.
2. Add one `AlertSound` entry to `lib/core/constants/alert_sounds.dart` with the
   raw resource name, iOS file name, asset path, and label ARB key.
3. Add the label to `app_en.arb` and `app_ar.arb`. The Settings radio list,
   preview, Android channel, and tests pick it up from the registry.

Android channel IDs include the sound id and vibration flag because Android
fixes a channel's sound after creation. Changing either setting creates a new
channel, deletes stale `dose_alert_*` channels and the legacy `dose_reminders`
channel, then reschedules all pending alerts.
