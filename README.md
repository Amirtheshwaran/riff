# Riff

Flutter UI prototype exploring a mixed-media social feed (text posts, photo drops, short video cards, quote remixes, and a dual-identity composer).

## Current Status

This repository is a frontend prototype using in-memory Riverpod providers (`lib/shared/services/riff_service.dart`). It does not include a backend, authentication service, persistent database, or live media uploads.

Also note that `pubspec.yaml` declares `assets/images/`, which is not currently committed in the repository. Add placeholder or local images under `assets/images/` (or update `pubspec.yaml`) before building.

## Project Structure

```text
riff/
├── lib/
│   ├── core/
│   │   ├── navigation/     # App shell, GoRouter, bottom tabs
│   │   ├── theme/          # Dark canvas, accent palette, typography
│   │   └── widgets/        # Responsive desktop/mobile viewport wrapper
│   ├── features/
│   │   ├── compose/        # Creator UI (text, photos, video) and identity toggle
│   │   ├── explore/        # Explore UI with sample topics and hashtags
│   │   ├── feed/           # Timeline feed, post cards, thread sheets
│   │   ├── inbox/          # Sample notifications and activity UI
│   │   └── profile/        # Profile grid and mock mask vault
│   └── shared/
│       ├── models/         # RiffModel, RiffQuote, CommentModel
│       └── services/       # In-memory Riverpod NotifierProvider state
├── web/                    # Web client and PWA configuration
└── test/                   # Unit and widget tests
```

## Getting Started

Prerequisites: Flutter SDK (3.24+), plus Chrome for web testing or an Android/iOS emulator.

```bash
git clone https://github.com/Amirtheshwaran/riff.git
cd riff
flutter pub get
flutter test
flutter run -d chrome
```

To build the static web bundle:

```bash
flutter build web --release
```
