# Riff ⚡

> **A mixed-media microblogging and social discourse platform.**  
> Text takes, photo drops, short video clips, and quote remixes in one unified timeline.

---

## Overview

Most platforms force you into a single medium. If you have a quick text take, you shouldn't have to record a video. If you took photos, you shouldn't be locked into a text-only feed.

**Riff unites multiple formats into a single, clean timeline:**

- **Text Takes**: Rapid microblogging, rants, and observations with high-contrast typography.
- **Photo Drops**: Multi-image galleries and photo carousels.
- **Short Video Clips**: Fast-loading vertical video clips.
- **Riff On This (Remixing)**: Quote any post with your own take or video response.
- **Dual Identity**: Switch between your **Verified Handle** (`@username`) and your **Mask Alias** (`@masked_alias`) on a post-by-post basis.
- **Thread Discussions**: Nested discussion threads with multi-level replies.

---

## Project Structure

```text
riff/
├── lib/
│   ├── core/
│   │   ├── navigation/     # App shell, GoRouter & bottom tabs
│   │   ├── theme/          # Dark canvas, neon accent palette, typography
│   │   └── widgets/        # Responsive desktop/mobile viewport wrapper
│   ├── features/
│   │   ├── compose/        # 3-format creator (Text, Photos, Video) + Identity slider
│   │   ├── explore/        # Trending topics, hashtags, and viral audio tracks
│   │   ├── feed/           # Timeline feed with dynamic post cards & thread sheets
│   │   ├── inbox/          # Remix notifications, likes, and activity
│   │   └── profile/        # Verified grid & private Mask Vault
│   └── shared/
│       ├── models/         # RiffModel, RiffQuote, CommentModel
│       └── services/       # Riverpod state management & feed streams
├── web/                    # Web client & PWA configuration
└── test/                   # Unit and widget tests
```

---

## Getting Started

### Prerequisites
- Flutter SDK (3.24+)
- Chrome (for web testing) or an Android/iOS emulator

### Installation

```bash
# Clone the repository
git clone https://github.com/Amirtheshwaran/riff.git
cd riff

# Install dependencies
flutter pub get

# Run tests
flutter test

# Run on Web
flutter run -d chrome

# Run on Mobile (connected device)
flutter run
```

---

## Web Build

Riff includes responsive layout support and PWA configuration out of the box:

```bash
flutter build web --release
```

The output in `build/web` can be deployed directly to Firebase Hosting, Vercel, or any static host.
