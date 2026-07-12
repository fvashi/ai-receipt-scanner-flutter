# ReceiptAI

AI-powered receipt scanner and expense tracker. Photograph a receipt, Gemini
Vision extracts the merchant/amount/date/category, you confirm it, and it's
tracked locally with a dashboard and monthly breakdowns.

[![CI](https://github.com/<your-org>/<your-repo>/actions/workflows/ci.yml/badge.svg)](https://github.com/<your-org>/<your-repo>/actions/workflows/ci.yml)

> Replace `<your-org>/<your-repo>` above with this repo's actual GitHub path
> once it's pushed — the badge won't resolve until then.

## Screenshots

| Login | Dashboard | Scanner | Review | Expenses |
|---|---|---|---|---|
| _add screenshot_ | _add screenshot_ | _add screenshot_ | _add screenshot_ | _add screenshot_ |

## Tech stack

- **Framework**: Flutter (Dart), Material 3
- **State management**: flutter_bloc / BLoC pattern
- **Navigation**: go_router
- **Dependency injection**: get_it + injectable
- **Local storage**: Isar
- **Auth**: Firebase Auth + Google Sign-In
- **AI**: Google Gemini (`google_generative_ai`), `gemini-1.5-flash`
- **Charts**: fl_chart
- **Other**: shimmer, image_picker, permission_handler, connectivity_plus,
  csv, share_plus, path_provider, intl

## Architecture

Clean Architecture, 3 layers per feature (`data` / `domain` / `presentation`),
under `lib/features/<feature>/`. Cross-cutting app wiring (router, DI, theme)
lives in `lib/app/` and `lib/core/`.

## Setup

### 1. Prerequisites

- Flutter (stable channel)
- An Android/iOS device or emulator
- A Firebase project with Google Sign-In enabled
- A Gemini API key ([Google AI Studio](https://aistudio.google.com/apikey))

### 2. Firebase

1. Create a Firebase project and add an Android app (package name
   `com.fieryvashi.receipt_ai`, or whatever you set in
   `android/app/build.gradle.kts`) and/or an iOS app.
2. Download `google-services.json` and place it at `android/app/google-services.json`.
3. Download `GoogleService-Info.plist` and place it at `ios/Runner/GoogleService-Info.plist`.
4. Enable the **Google** sign-in provider in Firebase Authentication.

Both files are gitignored — never commit them.

### 3. Gemini API key

The key is read at build/run time via `--dart-define`, **not** hardcoded and
**not** loaded from a `.env` file:

```bash
flutter run --dart-define=GEMINI_API_KEY=your_key_here
```

For a release build:

```bash
flutter build apk --release --dart-define=GEMINI_API_KEY=your_key_here
```

If you'd rather keep the key in a local file instead of typing it every time,
create a gitignored `.env` (already covered by `.gitignore`) and load it with
a `--dart-define-from-file=.env`-style flag, or a package like
`flutter_dotenv` — this project currently expects the value via `--dart-define`
directly.

### 4. Install & run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run --dart-define=GEMINI_API_KEY=your_key_here
```

## Known issues

- **Android release build currently fails**: `isar_flutter_libs 3.1.0+1`
  hardcodes `compileSdkVersion 30` in its own Gradle module, which can't
  resolve `android:attr/lStar` (API 31+) under the AGP version this Flutter
  SDK ships with. Debug builds are unaffected. See the Gradle comment in
  `android/build.gradle.kts` for what was tried; resolving this needs either
  an Isar major-version upgrade or pinning an older project-wide AGP.
- Signing: release builds currently use the debug signing config
  (`android/app/build.gradle.kts`) — set up a real keystore before
  distributing.

## Download

APK: _add a link to the latest release/build artifact once CI is producing one_.

## Testing

```bash
flutter analyze
flutter test
```
