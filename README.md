# ReceiptAI — AI Expense Tracker

AI-powered Flutter app that scans receipts and tracks expenses
automatically using Google Gemini Vision.

## Screenshots

![Login](screenshots/login_page.png)
![Scan](screenshots/scan_page.png)
![Extracted data](screenshots/scan_extracted.png)
![Dashboard](screenshots/dashboard_page.png)
![Monthly expenses](screenshots/monthly_expenses.png)

## Features

- 📸 Camera receipt scanning
- 🤖 AI data extraction via Google Gemini Vision API
- ✏️ Editable review screen with confidence indicator
- 📊 Monthly dashboard with category pie chart
- 🏷️ Auto-categorization (Food, Transport, Shopping, Entertainment, Health, Utilities...)
- 📤 CSV export
- 🔐 Google Sign-In (Firebase Auth)
- 💾 Offline-first local storage (Isar DB)
- ⚡ Clean Architecture + BLoC + GoRouter

## Tech Stack

| Layer | Technology |
| --- | --- |
| Framework | Flutter + Dart |
| State Management | flutter_bloc |
| Architecture | Clean Architecture |
| AI | Google Gemini 2.5 Flash |
| Auth | Firebase Auth + Google Sign-In |
| Local DB | Isar |
| Navigation | GoRouter |
| Dependency Injection | get_it + injectable |
| Charts | fl_chart |
| CI/CD | GitHub Actions |

## Architecture

```text
lib/
├── core/          # Theme, constants, errors, shared widgets
├── app/           # Router, DI setup, app-wide wiring
├── features/
│   ├── auth/      # Login, Firebase Auth, Google Sign-In
│   ├── scanner/   # Camera capture, Gemini integration, review screen
│   ├── expenses/  # Local storage, expense list, CSV export
│   └── dashboard/ # Monthly summary, category charts
```

Each feature follows Data → Domain → Presentation layers.

## Download

📱 [Download APK (v1.0.0)](https://github.com/fvashi/ai-receipt-scanner-flutter/releases/tag/v1.0.0)

## Setup

1. Clone the repo.
2. Create a Firebase project, add an Android/iOS app, and download
   `google-services.json` → place it in `android/app/` (and
   `GoogleService-Info.plist` → `ios/Runner/` for iOS). Enable the
   **Google** sign-in provider in Firebase Authentication.
3. Get a Gemini API key from [Google AI Studio](https://aistudio.google.com/apikey).
4. Run:

   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   flutter run --dart-define=GEMINI_API_KEY=your_key_here
   ```

## Testing

```bash
flutter analyze
flutter test
```

## CI Status

![CI](https://github.com/fvashi/ai-receipt-scanner-flutter/actions/workflows/ci.yml/badge.svg)
