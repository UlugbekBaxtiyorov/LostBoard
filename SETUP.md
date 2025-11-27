# LostBoard Setup Guide

## Prerequisites

1. **Flutter SDK**: Install Flutter (>=3.0.0) from [flutter.dev](https://flutter.dev)
2. **Android Studio** or **VS Code** with Flutter extensions
3. **Google Maps API Key**: Get one from [Google Cloud Console](https://console.cloud.google.com/)

## Initial Setup

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Configure Google Maps API Key

#### Android

1. Open `android/app/src/main/AndroidManifest.xml`
2. Replace `YOUR_GOOGLE_MAPS_API_KEY_HERE` with your actual API key in the `<meta-data>` tag

#### iOS

1. Open `ios/Runner/Info.plist`
2. Replace `YOUR_GOOGLE_MAPS_API_KEY_HERE` with your actual API key in the `GMSApiKey` key

3. Open `ios/Runner/AppDelegate.swift`
4. The API key will be automatically loaded from Info.plist

### 3. iOS Additional Setup

If you're building for iOS, run:

```bash
cd ios
pod install
cd ..
```

### 4. Run the App

```bash
# For Android
flutter run

# For iOS (Mac only)
flutter run -d ios
```

## Permissions

The app requires the following permissions:

- **Location**: To mark where items were found/lost
- **Camera**: To take photos of items
- **Photo Library**: To select images from gallery

These are already configured in:
- Android: `android/app/src/main/AndroidManifest.xml`
- iOS: `ios/Runner/Info.plist`

## Project Structure

```
lib/
├── main.dart              # App entry point
├── models/                # Data models
│   └── item_model.dart
├── screens/               # App screens
│   ├── home_screen.dart
│   ├── lost_items_screen.dart
│   ├── post_item_screen.dart
│   ├── item_detail_screen.dart
│   └── map_screen.dart
├── widgets/               # Reusable widgets
│   └── item_card.dart
├── providers/             # State management
│   └── item_provider.dart
├── services/              # Business logic
│   ├── database_service.dart
│   └── location_service.dart
└── utils/                 # Utilities
    └── constants.dart
```

## Features Implemented

✅ Home screen with navigation
✅ Browse lost items with search
✅ Post found items with location
✅ View items on map
✅ Local database storage (SQLite)
✅ Image picker for items
✅ Location services integration

## Next Steps

- [ ] Add user authentication
- [ ] Connect to backend API
- [ ] Add push notifications
- [ ] Implement item claiming functionality
- [ ] Add filters and sorting options
- [ ] Improve UI/UX

## Troubleshooting

### Android Build Issues

- Make sure you have Android SDK installed
- Check that `minSdkVersion` is 21 or higher
- Verify Google Maps API key is correctly set

### iOS Build Issues

- Run `pod install` in the `ios` directory
- Make sure you have Xcode installed
- Check that deployment target is iOS 12.0 or higher

### Location Not Working

- Check that location permissions are granted
- Verify location services are enabled on device
- For Android, ensure location permissions are in AndroidManifest.xml

