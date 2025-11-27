# LostBoard - Lost and Found App

A Flutter application for posting and finding lost items with integrated map functionality.

## Features

- 📍 View lost items on a map
- ➕ Post found items with location
- 🔍 Search for items
- 🗺️ Map integration for marking locations
- 💾 Local database storage

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Android Studio / Xcode
- Google Maps API key (for map functionality)

### Setup

1. Install dependencies:
```bash
flutter pub get
```

2. Configure Google Maps API:
   - Get your API key from [Google Cloud Console](https://console.cloud.google.com/)
   - Add it to `android/app/src/main/AndroidManifest.xml`
   - Add it to `ios/Runner/AppDelegate.swift`

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart
├── models/          # Data models
├── screens/         # App screens
├── widgets/         # Reusable widgets
├── services/        # Business logic & API services
├── providers/       # State management
└── utils/           # Utilities & constants
```

## License

This project is private and proprietary.

