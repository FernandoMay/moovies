# Moovies 🎬

**Moovies** is a movie discovery app that lets users browse popular films, build a watchlist, and save favorites — all backed by Firebase.

Built with **Flutter** using **Material 3** design and a bold red identity (`#E53935`).

## Stack

- **Flutter** — Cross-platform mobile framework (Material 3)
- **Firebase** — Authentication, Firestore (real-time favorites)
- **Provider** — State management
- **HTTP** — TMDB REST API integration

## Quick Start

```bash
flutter pub get
flutter run
```

Requires Firebase configuration and a TMDB API key (set in `lib/models.dart`).

## CI/CD

This project uses GitHub Actions for continuous integration. Every push or pull request to `main` runs:

- `flutter analyze` — static analysis (zero warnings)
- `flutter test` — unit tests (model serialization roundtrips)
