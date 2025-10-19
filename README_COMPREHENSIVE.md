# Sona Mobile 📱

> A sophisticated Flutter application with multi-environment support and comprehensive build automation.

[![Flutter Version](https://img.shields.io/badge/Flutter-3.x-blue.svg)](https://flutter.dev/)
[![Dart Version](https://img.shields.io/badge/Dart-3.x-blue.svg)](https://dart.dev/)
[![iOS](https://img.shields.io/badge/iOS-17.0+-lightgrey.svg)](https://developer.apple.com/ios/)
[![Android](https://img.shields.io/badge/Android-API%2035-green.svg)](https://developer.android.com/)

## 🎯 **Overview**

Sona Mobile is a cross-platform Flutter application designed for AI-powered conversation experiences. The app features a robust multi-flavor architecture supporting development, staging, and production environments with automated build processes and comprehensive Firebase integration.

## 🏗️ **Project Architecture**

### **Flavor System (Build Variants)**

The project implements a sophisticated flavor system with three distinct environments:

| Flavor | Bundle ID | Display Name | Environment | Default Build |
|---------|-----------|--------------|-------------|---------------|
| **Development** | `ai.hellosona.app.main` | "Sona Dev" | Development testing | Debug |
| **Staging** | `ai.hellosona.app.main` | "Sona Staging" | Pre-production testing | Debug |
| **Production** | `ai.hellosona.app.main` | "Sona" | Live production | Release |

### **Entry Points**

Each flavor has its dedicated entry point:

```
lib/
├── main.dart              # Default entry (uses dev)
├── main_dev.dart          # Development environment
├── main_staging.dart      # Staging environment
└── main_prod.dart         # Production environment
```

## 📁 **Project Structure**

```
sona-mobile/
├── lib/
│   ├── app.dart                    # Main app configuration
│   ├── main*.dart                  # Flavor entry points
│   ├── core/
│   │   └── config/
│   │       └── flavor_config.dart  # Environment configuration
│   ├── features/                   # Feature modules
│   └── gen/                        # Generated files
│
├── android/
│   └── app/
│       ├── src/
│       │   ├── dev/google-services.json      # Dev Firebase config
│       │   ├── staging/google-services.json  # Staging Firebase config
│       │   └── prod/google-services.json     # Prod Firebase config
│       └── build.gradle.kts               # Android flavor configuration
│
├── ios/
│   ├── Runner/
│   │   ├── Configurations/
│   │   │   ├── GoogleService-Info-Dev.plist     # Dev Firebase config
│   │   │   ├── GoogleService-Info-Staging.plist # Staging Firebase config
│   │   │   └── GoogleService-Info-Prod.plist    # Prod Firebase config
│   │   └── Assets.xcassets/
│   │       ├── AppIcon-Dev.appiconset/       # Dev app icons
│   │       ├── AppIcon-Staging.appiconset/   # Staging app icons
│   │       └── AppIcon-Prod.appiconset/      # Prod app icons
│   └── Runner.xcodeproj/
│       └── xcshareddata/xcschemes/
│           ├── Runner.xcscheme        # Default scheme
│           ├── Runner-Dev.xcscheme    # Development scheme
│           ├── Runner-Staging.xcscheme # Staging scheme
│           └── Runner-Prod.xcscheme   # Production scheme
│
├── assets/
│   ├── env/                        # Environment files
│   │   ├── .env.dev
│   │   ├── .env.staging
│   │   └── .env.prod
│   ├── icons/                      # Flavor-specific icons
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   ├── fonts/                      # Custom fonts
│   └── images/                     # App images
│
└── scripts/                        # Build automation
    ├── build.sh                    # Universal build script
    ├── setup-firebase.sh           # Firebase configuration
    ├── setup-ios-icons.sh          # iOS icon setup
    ├── setup-android-icons.sh      # Android icon setup
    └── generate-flavor-icons.sh    # Icon generation
```

## 🚀 **Quick Start**

### **Prerequisites**

- **Flutter SDK** 3.x or higher
- **Dart SDK** 3.x or higher
- **Xcode** 15+ (for iOS development)
- **Android Studio** with SDK 35+ (for Android development)
- **CocoaPods** (for iOS dependencies)

### **Installation**

1. **Clone the repository:**
   ```bash
   git clone https://github.com/hellosonaai/sona-mobile.git
   cd sona-mobile
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Install iOS dependencies:**
   ```bash
   cd ios && pod install && cd ..
   ```

4. **Set up environment files:**
   ```bash
   # Create your environment files in assets/env/
   cp assets/env/.env.example assets/env/.env.dev
   cp assets/env/.env.example assets/env/.env.staging
   cp assets/env/.env.example assets/env/.env.prod
   ```

## 🎮 **Running the App**

### **Development Commands**

```bash
# Run development flavor
flutter run --target lib/main_dev.dart

# Run staging flavor  
flutter run --target lib/main_staging.dart

# Run production flavor
flutter run --target lib/main_prod.dart
```

### **Platform-Specific Commands**

```bash
# Android with flavor
flutter run --target lib/main_dev.dart --flavor dev
flutter run --target lib/main_staging.dart --flavor staging
flutter run --target lib/main_prod.dart --flavor prod

# iOS with specific device
flutter run --target lib/main_dev.dart -d "iPhone 15 Pro"
```

## 🏗️ **Building for Release**

### **Using Build Scripts (Recommended)**

The project includes comprehensive build scripts for automated building:

```bash
# Build development flavor for both platforms
./scripts/build.sh dev both

# Build staging for Android only
./scripts/build.sh staging android

# Build production for iOS only
./scripts/build.sh prod ios

# Build with specific build type
./scripts/build.sh dev android debug
./scripts/build.sh prod ios release
```

### **Manual Build Commands**

```bash
# Android APK
flutter build apk --flavor dev --target lib/main_dev.dart
flutter build apk --flavor staging --target lib/main_staging.dart  
flutter build apk --flavor prod --target lib/main_prod.dart --release

# Android App Bundle
flutter build appbundle --flavor prod --target lib/main_prod.dart --release

# iOS
flutter build ios --target lib/main_dev.dart --debug
flutter build ios --target lib/main_prod.dart --release

# iOS IPA (for distribution)
flutter build ipa --target lib/main_prod.dart --release
```

## ⚙️ **Configuration**

### **Environment Variables**

Each flavor loads its configuration from dedicated environment files:

```env
# assets/env/.env.dev
API_BASE_URL=https://dev-api.hellosona.ai
FIREBASE_PROJECT_ID=sona-dev
DEBUG_MODE=true

# assets/env/.env.staging  
API_BASE_URL=https://staging-api.hellosona.ai
FIREBASE_PROJECT_ID=sona-staging
DEBUG_MODE=true

# assets/env/.env.prod
API_BASE_URL=https://api.hellosona.ai
FIREBASE_PROJECT_ID=sona-prod
DEBUG_MODE=false
```

### **Firebase Configuration**

Firebase configurations are automatically managed per flavor:

```bash
# Set up Firebase for specific flavor
./scripts/setup-firebase.sh dev
./scripts/setup-firebase.sh staging  
./scripts/setup-firebase.sh prod
```

### **Icons and Branding**

Each flavor has its own icon set and branding:

```bash
# Set up all flavor icons
./scripts/setup-all-icons.sh

# Set up specific platform icons
./scripts/setup-android-icons.sh
./scripts/setup-ios-icons.sh

# Generate new flavor icons
./scripts/generate-flavor-icons.sh
```

## 🧪 **Testing**

### **Unit Tests**

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

### **Widget Tests**

```bash
# Run widget tests
flutter test test/widget_test.dart
```

### **Integration Tests**

```bash
# Run integration tests
flutter drive --target=test_driver/app.dart
```

## 📱 **Platform-Specific Setup**

### **iOS Setup**

1. **Xcode Configuration:**
   ```bash
   open ios/Runner.xcworkspace
   ```

2. **Update Team ID:**
   - Open Xcode project
   - Select Runner target
   - Update Development Team ID in Signing & Capabilities

3. **TestFlight Setup:**
   - Configure provisioning profiles for each flavor
   - Set up App Store Connect for distribution

### **Android Setup**

1. **Signing Configuration:**
   ```bash
   # Create key.properties file
   echo "storePassword=<your-store-password>" > android/key.properties
   echo "keyPassword=<your-key-password>" >> android/key.properties
   echo "keyAlias=<your-key-alias>" >> android/key.properties
   echo "storeFile=<path-to-your-keystore>" >> android/key.properties
   ```

2. **Firebase Setup:**
   - Download `google-services.json` files for each flavor
   - Place in respective `android/app/src/{flavor}/` directories

## 🔧 **Development Tools**

### **Code Generation**

```bash
# Generate code (if using code generation)
flutter packages pub run build_runner build

# Watch for changes
flutter packages pub run build_runner watch
```

### **Analysis**

```bash
# Analyze code
flutter analyze

# Format code
dart format .
```

### **Dependencies**

```bash
# Update dependencies
flutter pub upgrade

# Get dependencies
flutter pub get

# Check for outdated packages
flutter pub outdated
```

## 📊 **Build Outputs**

Build artifacts are organized in the `artifacts/` directory:

```
artifacts/
├── android/
│   ├── app-dev-debug.apk
│   ├── app-staging-debug.apk
│   ├── app-prod-release.apk
│   └── app-prod-release.aab
└── ios/
    ├── Runner-dev.app
    ├── Runner-staging.app
    ├── Runner-prod.app
    └── Runner-prod.ipa
```

## 🚨 **Troubleshooting**

### **Common Issues**

1. **iOS Build Failures:**
   ```bash
   # Clean and rebuild
   flutter clean
   cd ios && rm -rf Pods Podfile.lock && pod install && cd ..
   flutter pub get
   ```

2. **Android Build Issues:**
   ```bash
   # Clean Gradle cache
   cd android && ./gradlew clean && cd ..
   flutter clean
   flutter pub get
   ```

3. **Firebase Configuration:**
   ```bash
   # Reset Firebase setup
   ./scripts/setup-firebase.sh <flavor>
   ```

### **Environment Issues**

```bash
# Check Flutter configuration
flutter doctor -v

# Check devices
flutter devices

# Check available emulators
flutter emulators
```

## 🤝 **Contributing**

1. **Fork the repository**
2. **Create a feature branch:** `git checkout -b feature/amazing-feature`
3. **Commit changes:** `git commit -m 'Add amazing feature'`
4. **Push to branch:** `git push origin feature/amazing-feature`
5. **Open a Pull Request**

### **Development Guidelines**

- Follow the established flavor pattern for new features
- Update documentation for any architectural changes
- Ensure all flavors build successfully before submitting
- Include tests for new functionality
- Update environment configurations as needed

## 📋 **Scripts Reference**

| Script | Description | Usage |
|--------|-------------|-------|
| `build.sh` | Universal build script | `./scripts/build.sh <flavor> <platform> [build_type]` |
| `setup-firebase.sh` | Configure Firebase | `./scripts/setup-firebase.sh <flavor>` |
| `setup-ios-icons.sh` | Set up iOS icons | `./scripts/setup-ios-icons.sh` |
| `setup-android-icons.sh` | Set up Android icons | `./scripts/setup-android-icons.sh` |
| `generate-flavor-icons.sh` | Generate flavor icons | `./scripts/generate-flavor-icons.sh` |
| `run.sh` | Development runner | `./scripts/run.sh <flavor>` |

## 🏷️ **Versioning**

This project uses semantic versioning. Version information is managed in:
- `pubspec.yaml` - Main version configuration
- `android/app/build.gradle.kts` - Android version codes
- `ios/Runner/Info.plist` - iOS version configuration

## 📄 **License**

This project is proprietary software owned by HelloSona AI. All rights reserved.

## 📞 **Support**

For technical support or questions:
- **Repository:** [sona-mobile](https://github.com/hellosonaai/sona-mobile)
- **Issues:** Use GitHub Issues for bug reports and feature requests
- **Documentation:** Refer to additional README files for specific topics

---

**Built with ❤️ by the HelloSona AI team**