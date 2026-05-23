# app-feed-alerta

[![Flutter](https://img.shields.io/badge/Flutter-SDK_2.18+-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-2.18+-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Cross-platform Flutter app — internally named **elite_feed** — that delivers an alert/feed experience to mobile, web, and desktop targets. Built as a companion to the [Whodo](https://whodo.com.br/) platform.

## Highlights

- Local notifications via `flutter_local_notifications`.
- Camera / gallery picking via `image_picker`.
- Native splash screen and adaptive icons configured for Android + iOS.
- `lucide_icons` for a consistent iconography across platforms.
- Date and time formatting via `intl`.

## Platforms

Flutter scaffolds are present for: **Android**, **iOS**, **Web**, **Windows**, **macOS**, **Linux**.

## Project structure

```
.
├── lib/                # Dart source — application logic and UI
├── assets/             # Logo and bundled assets
├── android/ios/web/    # Per-platform projects scaffolded by Flutter
├── windows/macos/linux/
├── test/               # Widget and unit tests
├── pubspec.yaml        # Package manifest
├── analysis_options.yaml # Dart analyzer rules
└── .gitlab-ci.yml      # GitLab CI pipeline
```

## Requirements

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `>=2.18.0 <3.0.0`)
- For Android builds: Android Studio + SDK
- For iOS builds: Xcode + CocoaPods (macOS)

## Getting started

```bash
git clone https://github.com/lucasdcorrea1/app-feed-alerta.git
cd app-feed-alerta
flutter pub get
flutter run
```

## Building for production

```bash
# Android APK
flutter build apk --release

# iOS (requires macOS + Xcode)
flutter build ipa --release

# Web
flutter build web --release
```

## Author

**Lucas Damas Correa**
- GitHub: [@lucasdcorrea1](https://github.com/lucasdcorrea1)
- LinkedIn: [lucas-damas](https://www.linkedin.com/in/lucas-damas/)

Released under the [MIT License](LICENSE).
