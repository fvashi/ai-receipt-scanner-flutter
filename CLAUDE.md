# CLAUDE.md

## Project: ReceiptAI — Flutter Expense Tracker

## What this app is
AI-powered receipt scanner and expense tracker.
Users photograph receipts, Gemini Vision extracts data,
user confirms, expenses are stored locally and visualized.

## Target audience
Portfolio project demonstrating production Flutter skills
for Upwork clients. Must look and feel like a shipped app.

## Architecture: Clean Architecture (strict)
3 layers — never violate boundaries:
- data/     → API calls, DB, models, repository impls
- domain/   → entities, repository interfaces, use cases
- presentation/ → BLoC, pages, widgets

## State management: BLoC only
- Every feature has its own Bloc, Event, State files
- No setState() anywhere except truly local UI state
  (e.g. TextEditingController focus)
- Use Equatable on all states and events

## Navigation: GoRouter only
- All routes defined in app/router.dart
- Use typed routes
- Auth guard on all routes except /login

## Dependency injection: GetIt + Injectable
- Register all repositories, datasources, blocs in injection.dart
- Never instantiate dependencies directly in widgets

## Local storage: Isar
- All models use @collection annotation
- Never access Isar directly from BLoC — always through repository

## Code style rules
- No magic strings — use constants
- No hardcoded colors — use AppTheme tokens only
- All text styles from AppTheme.textTheme — never inline
- Widget files: one widget per file
- Max file length: 200 lines — split if longer
- All async errors caught and surfaced to BLoC error state

## UI standards (non-negotiable)
- Material 3 (useMaterial3: true)
- Every screen has: loading state, error state, empty state
- No placeholder UI — every screen must look shippable
- Spacing system: 4/8/12/16/24/32px only
- Corner radius: 12px cards, 8px buttons, 16px bottom sheets
- Typography scale defined in AppTheme — use it
- Color palette defined in AppColors — use it
- Primary: #6C63FF  Surface: #F8F7FF  Error: #E53935

## Packages already added (do not re-add)
flutter_bloc, equatable, firebase_core, firebase_auth,
google_sign_in, google_generative_ai, image_picker,
isar, isar_flutter_libs, path_provider, go_router,
fl_chart, csv, share_plus, intl, get_it, injectable,
shimmer, cached_network_image

## What "done" means for every feature
A feature is done when:
1. BLoC handles loading / success / error states
2. UI reflects all three states visibly
3. Navigation works end to end
4. No TODO comments left
5. Runs without errors on flutter run