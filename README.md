# Medication Tracker

[Mostafa Hegazy](https://github.com/DevMostafaHegazy) · [GitHub](https://github.com/DevMostafaHegazy) · MIT

A private, offline medication and taper-plan reminder built with Flutter. The app keeps the
whole medication routine on the device: schedules, taper phases, taken/skipped history, doctors,
visits, prescription photos, PDF reports, on-device app storage, and local
notification actions.

No account. No analytics. No background network calls. No sample health data. The only outbound
links are the two explicit developer links in Settings, opened on tap.

![Medication Tracker app icon](assets/images/app_icon_1024.png)

## Download

The latest Android APK is attached to the [GitHub release](https://github.com/DevMostafaHegazy/medication-tracker/releases/latest).
The build is signed with the project's debug signing key, so Android may ask you to allow
installing from this source; verify the download comes from this repository.

## What is included

- **Today** — a week strip, morning/mid-day/evening/night groups, a daily progress ring,
  late-dose treatment, spring press feedback, success haptics, and an animated completed state.
- **Medications** — current, paused, and finished lists; pause, resume, finish, and delete;
  fixed-time, interval, and weekday schedules; ordered taper phases with a timeline.
- **Dose actions** — taken and skipped logs update the pill count immediately. Missed doses are
  derived from the schedule; adherence is calculated from actual due doses.
- **Doctors and visits** — doctor contact cards with tap-to-call, visit notes, multiple
  prescription photos with pinch-to-zoom, a next-visit reminder, and prescribed-medication links.
- **History** — a monthly calendar with taken/missed/skipped/upcoming states, tap-through day
  detail, and adherence percentage.
- **Search** — local search across medications, doctors, and visits.
- **Reports** — a clean PDF for a doctor over a chosen date range, including current medications
  and generated dose history.
- **Backup** — a shareable ZIP with JSON table data plus prescription images. Restore validates
  the archive, remaps local image paths, and restores relations by ID.
- **Notifications** — exact, timezone-aware reminders with seven-day rolling rescheduling, a
  60-notification iOS ceiling, Android heads-up actions, selectable alert sounds, persistent
  ringing until the patient responds, and a fully background action handler that opens its own
  Drift connection.
- **Android home widget** — the next unlogged dose, updated whenever app data or settings change.
- **Settings** — system/light/dark theme, English/Arabic, large text, biometric app lock,
  lock-screen name privacy, notification permissions, battery guidance, backup/restore, report,
  the notice, developer links, about, and the MIT license.
- **Design** — a single central `GlassContainer` for navigation-layer glass, solid content cards,
  the bundled Plus Jakarta Sans and IBM Plex Sans Arabic fonts, WCAG-conscious token colors,
  reduced-motion fallback, and a low-core blur fallback.

## Screens and navigation

The five persistent destinations are Today, Medications, Records (doctors and visits), History,
and Settings. Detail, edit, search, report, and license screens open above the tab shell using
Cupertino pages with swipe-back on both platforms. The tab container uses a fade-through
transition while keeping each navigator alive.

## Tech stack

- Flutter stable / Dart 3 null safety
- Riverpod 3 with `riverpod_annotation` + `riverpod_generator`
- Drift + SQLite with DAOs and repository interfaces
- `flutter_local_notifications`, `timezone`, `flutter_timezone`
- `go_router`
- `image_picker`, `local_auth`, `pdf`, `printing`, `archive`, `share_plus`, `file_selector`,
  `home_widget`, `url_launcher`, `shared_preferences`
- Generated ARB localizations with English and Arabic (RTL)

## Architecture

```text
lib/
  main.dart                 App bootstrap, overrides, notification callbacks
  app.dart                  Theme, locale, scaling, lifecycle sync, app-lock gate
  core/
    theme/                  Tokens, typography, theme, motion, glass tokens
    widgets/                GlassContainer, tab bar, page scaffold, sheets, fields, states
    router/                 GoRouter tree
    services/               Notifications, scheduler, background actions, PDF, backup,
                            image storage, auth, settings shortcuts, home widget, phone
    settings/               Persisted settings model and store
    providers/              Database/settings/service providers and sync coordinator
    l10n/                   ARB files and generated localizations
    utils/                  Haptics and shared helpers
  data/
    database/               Drift database, tables, DAOs
    repositories/           Drift-backed repository implementations and mappers
  domain/
    entities/               Medication/phase, dose, doctor, visit
    repositories/           Abstract storage contracts
    usecases/               Taper resolver, schedule builder, adherence calculator
  features/
    onboarding/             One-time medical disclaimer
    today/                  Week strip, grouped dose cards, progress ring
    medications/            List, add/edit, details, taper timeline, schedule form
    doctors/                List, form, profile with visits + prescribed meds
    visits/                 Records destination, visit form, detail, photos
    history/                Calendar and day details
    search/                 Local cross-record search
    settings/               Preferences, permissions, reports, about, backup entry points
    shell/                  Persistent animated tab container
test/
  domain/                   Taper boundaries, schedules, adherence
```

Repository interfaces live in `domain/repositories`; Drift implementations live in
`data/repositories`. Widgets do not touch the database. Screens read providers; provider-level
actions write through repositories and then synchronize reminders and the home widget.

## Prerequisites

- Flutter stable (the project was built with Flutter 3.50.1 / Dart 3.14)
- Android SDK Platform 37 and Build Tools 36+ (required by the notification plugin)
- Java 17 or 21 (`JAVA_HOME` set)
- For iOS: Xcode 16+, CocoaPods, and a development team for the Time Sensitive entitlement

## Run

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build
flutter run
```

The project targets Android and iOS only. No backend is required.

## Test and analyze

```bash
flutter analyze
flutter test
```

Taper tests cover phase boundaries, finite last phases, ongoing phases, before-start, paused,
finished, and after-end cases. Schedule and adherence tests cover the other date logic.

## Build the Android release APK

```bash
flutter build apk --release
cp build/app/outputs/flutter-apk/app-release.apk medication-tracker-release.apk
```

The checked-in Gradle configuration signs release builds with the local debug key so the checked
deliverable installs immediately. For a real store release, create a keystore, add
`key.properties`, and replace the release `signingConfig` in
`android/app/build.gradle.kts`. Do not publish the debug-signed artifact.

The APK is also copied to the project root as `medication-tracker-release.apk` for convenience.

## Notification setup (already configured)

### Android

`AndroidManifest.xml` declares:

- `POST_NOTIFICATIONS`, `VIBRATE`
- `SCHEDULE_EXACT_ALARM`, `USE_EXACT_ALARM`
- `RECEIVE_BOOT_COMPLETED`
- the plugin's scheduled, boot, and action receivers
- the medication home-widget receiver

The application uses `FlutterFragmentActivity` so `local_auth` can present biometric/PIN UI, and
a small native MethodChannel opens notification, battery, and app settings pages.

If the user denies notifications or exact alarms, Settings shows the permission state and offers
the relevant System Settings page. Android can still delay reminders on aggressive OEM battery
managers; Settings contains the battery-optimization guidance and an entry point to battery
settings.

### iOS

`Info.plist` declares Camera, Photo Library, and Face ID usage descriptions. The project includes
`Runner.entitlements` with `com.apple.developer.usernotifications.time-sensitive`; select a signing
team that supports the capability before building on a device. Notification categories and the
Taken / Snooze 10 min / Skip actions are registered by `NotificationService`.

### Background actions

Android shows no UI for notification actions and iOS actions do not request foreground presentation.
The entry point is `notificationActionBackgroundEntry` in
`lib/core/services/notification_action_handler.dart`. It:

1. initializes plugins in the background isolate,
2. opens a fresh Drift database connection with `openAppDatabase(background: true)`,
3. writes the taken/skipped log and decrements pills,
4. cancels the reminder group,
5. reschedules the rolling window and refreshes the home widget.

## Notification behavior

- Seven-day rolling window, nearest reminders first.
- iOS keeps the pending count at or below 60 to leave headroom under the OS limit.
- Android persistent mode uses alarm-usage channels, the insistent flag, an ongoing
  notification, and follow-ups every two minutes for 20 minutes; each one expires as the next
  appears, and the last remains until Taken, Snooze, Skip, or a body tap. Persistent off keeps the
  original single alert plus three ten-minute repeats.
- iOS uses a Time Sensitive interruption level, per-dose threads, at most five two-minute
  follow-ups, and actions without launching the app. iOS cannot loop a sound.
- Doses already logged are not rescheduled. The app reschedules after edits, pause/resume,
  taking/skipping, app launch/resume, and notification actions.
- Privacy mode removes the medication name from notification titles/bodies and marks Android
  notifications private on the lock screen.
- Refill alerts fire when tracked pills are at or below roughly three days of scheduled use, then
  remain quiet until the medication is edited/replenished.

## How to add an alert sound

1. Put the WAV in `assets/sounds/`, copy it to `android/app/src/main/res/raw/`, and add it to the
   iOS Runner target's Copy Bundle Resources. Each tone must be under 30 seconds; 2.0 seconds is
   ideal for the insistent loop. `assets/sounds/source/` keeps the untouched original.
2. Add one entry to `lib/core/constants/alert_sounds.dart` with its id, raw resource, iOS file,
   preview asset, and label ARB key. No other Dart file needs to change.
3. Add the localized label to `app_en.arb` and `app_ar.arb`, then run `flutter gen-l10n`.

The Android channel id includes the sound and vibration flag; changing either rebuilds the
channel, deletes old `dose_alert_*` and legacy `dose_reminders` channels, and reschedules every
pending alert.

## Backup format

The ZIP contains:

```text
backup.json
images/photo_<id>.<ext>
...
```

`backup.json` includes schema version 1 and serialized Drift rows for medications, phases, dose
logs, doctors, visits, and visit photos. Relations are preserved through IDs; restored photos are
copied into the app's private support directory and paths are remapped. App lock is deliberately
not part of a backup. A restore replaces health records after a destructive confirmation.

## How to add a feature

1. Add or extend an entity in `lib/domain/entities`.
2. Add a repository contract method in `lib/domain/repositories`, then implement it in
   `lib/data/repositories` using the relevant DAO.
3. Put calculations in `lib/domain/usecases` and add unit tests under `test/domain`.
4. Add any schema change as a new Drift migration version (`schemaVersion`), then regenerate.
5. Expose read state/mutations with `@riverpod` providers in the feature folder.
6. Build screens from token-based widgets; add strings to both ARB files and regenerate l10n.
7. Use `SyncService.sync()` after changes that affect reminders, the home widget, or dates.
8. Run analyzer, tests, and a release build.

## Customization

- Palette, surface, status, and glass colors: `lib/core/theme/app_colors.dart`
- Spacing, radii, durations, springs, blur values: `lib/core/theme/app_tokens.dart`
- Typography: `lib/core/theme/app_typography.dart`
- Tab destinations: `lib/features/shell/presentation/app_shell.dart`
- Glass behavior: one implementation in `lib/core/widgets/glass_container.dart`
- Strings: `lib/core/l10n/app_en.arb` and `lib/core/l10n/app_ar.arb`

## Privacy and safety

All health data is stored locally in the app sandbox. The app does not request the Android
INTERNET permission for release builds, has no analytics SDK, no account, and no cloud sync.
Prescription photos are copied into app-private storage and only absolute local paths are stored in
the database. Android OS backup is disabled to prevent the health database from being copied by the
platform without the user's knowledge; use the in-app ZIP backup instead.

The only outbound links are the GitHub and Facebook rows in Settings > About. They open in the
external browser or app only after an explicit tap. The app has no account, analytics, ads,
telemetry, cloud sync, or background network calls. It does not request the Android INTERNET
permission.

## Disclaimer

This notice is shown once on first launch and must be accepted. The same text remains available in
Settings > About > Important notice.

**English**

1. This app was built with AI-assisted “vibe coding”. It is free, open source, and provided “as is”
   without any warranty.
2. It is only a reminder tool. It cannot be relied on 100%. Errors of any kind may happen: late or
   missed notifications, wrong schedules, phone battery or notification settings, software bugs,
   and more.
3. Test it first with your own medications and follow it personally. Always keep another way to
   remember your doses (an alarm, a family member, your pharmacist).
4. It does not replace your doctor's instructions. Never skip or change a dose because of this app.
5. The developer is not responsible for any missed dose, harm, or damage resulting from using or
   relying on this app.

**العربية**

1. تم إنشاء هذا التطبيق بمساعدة الذكاء الاصطناعي (Vibe Coding). وهو مجاني ومفتوح المصدر ويُقدَّم
   «كما هو» دون أي ضمان.
2. هو مجرد أداة تذكير ولا يمكن الاعتماد عليه بنسبة 100%. قد تحدث أخطاء من أي نوع: تأخر الإشعارات أو
   عدم ظهورها، أو أخطاء في الجداول، أو بسبب إعدادات البطارية والإشعارات في هاتفك، أو أخطاء برمجية،
   وغير ذلك.
3. جرّبه أولاً بأدويتك وتابعه بنفسك بشكل شخصي. واحتفظ دائماً بوسيلة أخرى لتذكّر جرعاتك (منبّه، أحد
   أفراد أسرتك، أو الصيدلي).
4. لا يغني عن تعليمات طبيبك. لا تتخطَّ جرعة ولا تغيّرها بسبب هذا التطبيق.
5. المطوّر غير مسؤول عن أي جرعة فائتة أو ضرر أو خسارة ناتجة عن استخدام التطبيق أو الاعتماد عليه.

## Fonts and licenses

- Plus Jakarta Sans — SIL Open Font License 1.1, bundled under `assets/fonts/OFL-PlusJakartaSans.txt`
- IBM Plex Sans Arabic — SIL Open Font License 1.1, bundled under
  `assets/fonts/OFL-IBMPlexSansArabic.txt`
- Alert tone "Polite" from "Notifications" by akx (https://github.com/akx/Notifications),
  dual licensed CC BY 3.0 / CC0, used under CC0. Details in `assets/sounds/README.md`.
- Application code — MIT, Copyright (c) 2026 Mostafa Hegazy, see `LICENSE`

## Verification notes

The unit-testable date/taper/adherence rules run in CI on the Dart VM. Exact-alarm delivery,
notification action behavior with the app killed, biometrics, camera/photo permissions, launcher
icon rendering in OEM masks, the status-bar notification glyph, and the Android home widget require
a physical Android device (or an emulator with Google APIs) and are not fully verifiable from a
desktop release build. The iOS target is configured but requires macOS/Xcode and an Apple
development team to compile and test.

Launcher, adaptive, monochrome, splash, and notification assets are generated from code by
`dart run tool/generate_icons.dart`, then applied with `flutter_launcher_icons` and
`flutter_native_splash` (see the sections in `pubspec.yaml`). The master artwork lives in
`assets/icon/`.
