# Changelog

---

## [9a9c3ca] - 2026-12-30 15:11:20 IST

- **Progression**: `83b27ff` --> `a07545a` --> `9a9c3ca`
- **Old Commit Hash**: `83b27ff`
- **New Commit Hash**: `9a9c3ca`
- **Timestamp (IST)**: `2026-12-30 15:11:20 IST`
- **Commit Message**: `Add app icon and splash screen.`

### Progression Summary
Added dog and green park themed `app_icon.png` and `splash_logo.png` assets under `Source-Code/assets/`.
Generated resized Android launcher icons across all `mipmap-*` densities and configured the warm cream Android launch background.
Added the Flutter `SplashScreen` widget, wired it as the initial route in `main.dart`, and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [83b27ff] - 2026-12-30 15:07:10 IST

- **Progression**: `dc02976` --> `620c28b` --> `83b27ff`
- **Old Commit Hash**: `dc02976`
- **New Commit Hash**: `83b27ff`
- **Timestamp (IST)**: `2026-12-30 15:07:10 IST`
- **Commit Message**: `Add application theme.`

### Progression Summary
Added the `DogParksNear` design system in `Source-Code/lib/theme/app_theme.dart` using green, white, and natural earthy colors.
Defined consistent color, spacing, radius, and typography tokens along with styled cards, buttons, inputs, chips, app bar, icons, and navigation bar themes.
Applied `AppTheme.lightTheme` in `Source-Code/lib/main.dart` and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [dc02976] - 2026-12-30 15:05:30 IST

- **Progression**: `4138a5b` --> `8b5fb1e` --> `dc02976`
- **Old Commit Hash**: `4138a5b`
- **New Commit Hash**: `dc02976`
- **Timestamp (IST)**: `2026-12-30 15:05:30 IST`
- **Commit Message**: `Create application structure.`

### Progression Summary
Created the `DogParksNear` application architecture inside `Source-Code/` with `models/`, `services/`, `widgets/`, `screens/`, and `assets/` folders.
Added the `DogPark` model, in-memory `ParkService`, reusable `ParkCard` and `AmenityChip` widgets, and `AppShell`, `HomeScreen`, `ParkDetailScreen`, and `FavoritesScreen` screens.
Registered `assets/images/` and `assets/icons/` in `pubspec.yaml` and verified with `flutter analyze` and `flutter test` (all passing).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---

## [4138a5b] - 2026-12-30 15:03:00 IST

- **Progression**: `485c0e4` --> `4138a5b`
- **Old Commit Hash**: `485c0e4`
- **New Commit Hash**: `4138a5b`
- **Timestamp (IST)**: `2026-12-30 15:03:00 IST`
- **Commit Message**: `Setup DogParksNear project.`

### Progression Summary
Scaffolded the Flutter project for DogParksNear inside `Source-Code/` while preserving all existing `Common-Template` files and configurations.
Configured the Android `namespace`, `applicationId`, and `MainActivity.kt` package to `com.dogparksnear.app` and set the app display name to `DogParksNear`.
Verified the project with `flutter analyze` (no issues found) and `flutter test` (all tests passed).

### Keylogger Report
Log files are present in `setup/keylogger/Windows/logs/`.
Per repository rules, keylogger log contents were not read or displayed.
All changes in this commit were applied directly to `Source-Code/`.

---
