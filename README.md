# Vaddi Pro

Offline-first Vaddi Interest Calculator and Personal Financial Ledger built with Flutter for **Android, Web, and iOS**.

## Architecture

- **State Management:** Riverpod (`flutter_riverpod`)
- **Navigation:** `go_router` (`StatefulShellRoute.indexedStack` with 5 tabs: Home, Calculator, Ledger, Reports, Profile)
- **Localization (`l10n`):** `flutter_localizations` + `intl` (`.arb` files in `lib/l10n/` for English, Telugu, Hindi, extensible to all Indian languages)
- **Calculation & Settlement Engine:** Pure decimal-safe arithmetic via `package:decimal` in `lib/domain/services/interest_calculator_service.dart` and `lib/domain/services/settlement_service.dart`
- **Offline Storage:** `KeyValueStore` backed by `SharedPreferencesStore` (`shared_preferences`) for Android, iOS, and Web, with JSON backup & restore
- **Documents & Reminders:** PDF statements, CSV export, Promissory Note templates (`package:pdf` + `printing`), and due-date reminders (`ReminderService`)

## Calculation Conventions

1. **Village Vaddi:** Uses calendar years + months + `days / 30` (standard 30-day month convention for fractional days). Supports `₹ per ₹100 / month`, `% per month`, and `% per annum`.
2. **Simple Interest:** Supports `Actual/365` (default), `Actual/360`, and `30/360`.
3. **Compound Interest:** Uses exact `Decimal` exponentiation `(1 + r/k)^n` for full compounding periods (`monthly`, `quarterly`, `halfYearly`, `yearly`), plus simple interest for any remaining fractional period.
4. **Rounding:** Intermediate rate/period math uses 12 decimal places; final monetary outputs (`interestAmount`, `totalPayable`) round half-up to 2 decimal places (paise).

## Testing & Verification

```bash
flutter pub get
flutter analyze
dart test test/domain/services/interest_calculator_service_test.dart test/domain/services/settlement_service_test.dart test/data/repositories/ledger_repository_test.dart test/domain/services/export_and_reminder_service_test.dart
```

## Release Builds

### Android App Bundle (AAB) for Google Play
1. Generate an upload keystore:
   ```bash
   keytool -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. Copy `android/key.properties.example` to `android/key.properties` and fill in your keystore credentials (never commit `key.properties` or `.jks` files).
3. Build the release AAB:
   ```bash
   flutter build appbundle --release
   ```
   Output: `build/app/outputs/bundle/release/app-release.aab`

### Web Release
```bash
flutter build web --release
```
Output: `build/web/`
