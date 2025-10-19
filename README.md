# Sona Mobile (No Keyboard) 📱

> A clean Flutter application with multi-environment support - without keyboard extension complexity.

[![Flutter Version](https://img.shields.io/badge/Flutter-3.x-blue.svg)](https://flutter.dev/)
[![Dart Version](https://img.shields.io/badge/Dart-3.x-blue.svg)](https://dart.dev/)
[![iOS](https://img.shields.io/badge/iOS-17.0+-lightgrey.svg)](https://developer.apple.com/ios/)
[![Android](https://img.shields.io/badge/Android-API%2035-green.svg)](https://developer.android.com/)

## 🎯 Overview

This is a simplified version of the Sona Mobile application without the keyboard extension. It maintains all the core functionality, multi-flavor support, and build automation while removing the complexity of the iOS keyboard extension.

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.x+
- Dart SDK 3.x+
- Xcode 15+ (iOS)
- Android Studio (Android)

### Installation

1. **Clone and setup:**
   ```bash
   git clone https://github.com/asish0713/Sona-Mobile-No-Keyboard.git
   cd Sona-Mobile-No-Keyboard
   flutter pub get
   ```

2. **iOS setup:**
   ```bash
   cd ios && pod install && cd ..
   ```

3. **Configure environments:**
   ```bash
   cp assets/env/.env.example assets/env/.env.dev
   cp assets/env/.env.example assets/env/.env.staging  
   cp assets/env/.env.example assets/env/.env.prod
   ```

## 🎮 Running the App

```bash
# Development
flutter run --target lib/main_dev.dart

# Staging
flutter run --target lib/main_staging.dart

# Production
flutter run --target lib/main_prod.dart
```

## 🏗️ Building

```bash
# Using build scripts (recommended)
./scripts/build.sh dev android
./scripts/build.sh staging ios
./scripts/build.sh prod both

# Manual builds
flutter build apk --flavor dev --target lib/main_dev.dart
flutter build ios --target lib/main_prod.dart --release
```

## 📁 Project Structure

```
lib/
├── main.dart              # Default entry (dev)
├── main_dev.dart          # Development
├── main_staging.dart      # Staging  
├── main_prod.dart         # Production
├── core/
│   └── config/
│       └── flavor_config.dart
└── features/

android/app/src/
├── dev/google-services.json
├── staging/google-services.json
└── prod/google-services.json

ios/Runner/
├── Configurations/
│   ├── GoogleService-Info-Dev.plist
│   ├── GoogleService-Info-Staging.plist
│   └── GoogleService-Info-Prod.plist
└── Assets.xcassets/
    ├── AppIcon-Dev.appiconset/
    ├── AppIcon-Staging.appiconset/
    └── AppIcon-Prod.appiconset/
```

## 🎯 Flavors

| Flavor | Bundle ID | Display Name | Environment |
|---------|-----------|--------------|-------------|
| **dev** | `ai.hellosona.app.main` | "Sona Dev" | Development |
| **staging** | `ai.hellosona.app.main` | "Sona Staging" | Pre-production |
| **prod** | `ai.hellosona.app.main` | "Sona" | Production |

## ⚙️ Configuration

### Environment Files
Configure each environment in `assets/env/`:
- `.env.dev` - Development settings
- `.env.staging` - Staging settings  
- `.env.prod` - Production settings

### Firebase Setup
```bash
# Set up Firebase for each flavor
./scripts/setup-firebase.sh dev
./scripts/setup-firebase.sh staging
./scripts/setup-firebase.sh prod
```

### Icons
```bash
# Set up flavor-specific icons
./scripts/setup-android-icons.sh
./scripts/setup-ios-icons.sh
```

## 🧪 Testing

```bash
# Run tests
flutter test

# Analyze code
flutter analyze

# Format code  
dart format .
```

## 🛠️ Development

```bash
# Clean project
flutter clean

# Get dependencies
flutter pub get

# Check devices
flutter devices
```

## 📋 Available Scripts

- `build.sh` - Universal build script
- `setup-firebase.sh` - Firebase configuration
- `setup-android-icons.sh` - Android icon setup
- `setup-ios-icons.sh` - iOS icon setup
- `run.sh` - Development runner

## 🤝 Contributing

1. Fork the repository
2. Create feature branch: `git checkout -b feature/amazing-feature`
3. Commit changes: `git commit -m 'Add amazing feature'`
4. Push to branch: `git push origin feature/amazing-feature`
5. Open Pull Request

## 📄 License

Proprietary software. All rights reserved.

---

**Simplified and streamlined for better developer experience! 🚀**
