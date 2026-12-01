# Medication Tracker promo poster

This folder contains the reproducible screenshot + poster pipeline. It is
separate from the shipped app: nothing under `lib/` renders a poster, and the
only production change is the central `clockProvider`.

## Outputs

- `promo/medication-tracker-poster.png` — 2592 x 1800 (4x, 648 x 450 logical)
- `promo/medication-tracker-poster-1296x900.png` — 1296 x 900 (2x)
- `promo/raw/today.png` — Today, collapsed sheet (1080 x 2400)
- `promo/raw/doctors.png` — Records / Doctors, expanded sheet (1080 x 2400)
- `promo/raw/taper.png` — Prednisolone details (1080 x 2400)

The app under `lib/` is untouched by the pipeline. The clock abstraction lives in
`lib/core/time/clock.dart`; it defaults to `DateTime.now` and is overridden only
by the screenshot harness and tests.

## Emulator

Create a Pixel 7 AVD (API 34, Google APIs, x86_64) if it does not exist:

```bash
export ANDROID_HOME=/path/to/android-sdk
export ANDROID_SDK_ROOT=$ANDROID_HOME

$ANDROID_HOME/cmdline-tools/latest/bin/avdmanager create avd \
  -n promo_pixel7 \
  -k "system-images;android-34;google_apis;x86_64" \
  -d pixel_7

$ANDROID_HOME/emulator/emulator -avd promo_pixel7 \
  -no-snapshot -no-boot-anim -no-audio \
  -gpu host -no-window -memory 3072 -cores 4
```

The captured emulator is Pixel 7 at **1080 x 2400** (420 dpi, logical
411.4 x 914.3). Hardware acceleration was WHPX. `adb devices` must list
`emulator-5554` before driving.

## Capture the real screenshots

The integration test boots the real app (`MedicationTrackerApp`) with an
in-memory drift database, seeded demo data, a fixed clock of
**2026-11-30 07:45**, dark theme, English, Full glass, Full animations and a
no-op sync service (no notification permission prompts).

```bash
flutter pub get

flutter drive \
  --driver=test_driver/integration_test.dart \
  --target=integration_test/promo_screens_test.dart \
  -d emulator-5554
```

`test_driver/integration_test.dart` writes the three PNGs into `promo/raw/`.
The capture uses `binding.convertFlutterSurfaceToImage()` and
`binding.takeScreenshot(name)`, so no Android status bar or navigation bar is
included. Animations are advanced with explicit `pump(Duration)` calls.

## Compose and verify the poster

The composition test is skipped unless `PROMO=1`. Normal `flutter test` is
therefore unaffected.

```bash
# Windows bash / macOS / Linux
PROMO=1 flutter test test/promo/compose_poster_test.dart

# PowerShell
$env:PROMO = '1'; flutter test test/promo/compose_poster_test.dart
```

The test:

1. Loads `PlusJakartaSans-Regular.ttf` and `-Medium.ttf` with `FontLoader`.
2. Decodes and precaches the three screenshots and
   `assets/icon/icon_1024.png` inside `tester.runAsync`.
3. Renders `PromoPoster` at 648 x 450.
4. Writes both PNG sizes with `RepaintBoundary.toImage()`.
5. Fails on layout, font, dimension, pixel or screenshot checks and prints the
   measured values to the console.

The poster itself is defined in `test/promo/promo_poster.dart`; the product
name is the single constant `kPromoAppName`.

## Optional Arabic poster

Capture Arabic screenshots (RTL, Latin digits, same fixed clock and data):

```bash
flutter drive   --driver=test_driver/integration_test.dart   --target=integration_test/promo_screens_test.dart   -d emulator-5554   --dart-define=PROMO_AR=true
```

This writes `promo/raw/ar/today.png`, `doctors.png`, and `taper.png`. Compose
and verify the Arabic poster with the IBM Plex Sans Arabic family:

```bash
PROMO=1 PROMO_AR=1 flutter test test/promo/compose_poster_ar_test.dart
```

Output: `promo/medication-tracker-poster-ar.png` (2592 x 1800). Layout
positions are identical to the English poster; only text direction differs.

## Build-mode note

Flutter 3.50 can leave a generated Android plugin registrant containing the
dev-only `integration_test` plugin after a debug screenshot run. If
`flutter build apk --release` reports
`package dev.flutter.plugins.integration_test does not exist`, delete the
generated file and rebuild:

```bash
rm -f android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java
flutter build apk --release
```

The release APK in the project root was built after removing that generated
file.

## Demo data

- Dr. Ahmed Samir (Internal medicine, Nile Medical Center)
- Dr. Nour Hassan (Endocrinology)
- Dr. Mona Khaled (Dermatology)
- 5 visits, all linked to a doctor; Prednisolone is linked to Dr. Nour Hassan
- Prednisolone taper: 40 / 30 / 20 / 10 mg, 5 days each, starting 2026-11-23
- Omeprazole 20 mg at 07:30 (already taken at 07:32)
- Vitamin D 1 capsule at 14:00
- Magnesium 1 tablet at 21:00

All rows are fictional; phone numbers use the `0100 000 000x` placeholder
pattern.

## Notes

- The expanded Records state is used for `doctors.png` because it is the only
  detent that shows all three doctor rows. The app fades/scales the large hero
  count away as the sheet expands, so a single static detent cannot show both
  the hero count and the full list; the screenshot follows the real app.
- The Today hero in this build shows the day label (`Today`) above the
  countdown rather than a literal "Next dose · 08:00" string.
- `prescribedBy` is below the fold on the 1080 x 2400 medication page, so it is
  not visible in `taper.png`.
