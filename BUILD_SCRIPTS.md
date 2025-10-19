# Build Scripts Documentation

This document explains how to use the build scripts for Sona Mobile.

## 📁 Available Scripts

### Universal Build Script
- **File**: `scripts/build.sh`
- **Purpose**: Build any flavor for any platform
- **Usage**: `./scripts/build.sh <flavor> <platform> [build_type]`

### Flavor-Specific Build Scripts
- **Development**: `scripts/build-dev.sh`
- **Staging**: `scripts/build-staging.sh`
- **Production**: `scripts/build-prod.sh`

### Run Script
- **File**: `scripts/run.sh`
- **Purpose**: Run the app in development mode
- **Usage**: `./scripts/run.sh <flavor> [device]`

## 🚀 Build Script Usage

### Universal Build Script

```bash
# Basic syntax
./scripts/build.sh <flavor> <platform> [build_type]

# Examples
./scripts/build.sh dev android                    # Dev Android debug
./scripts/build.sh staging ios release            # Staging iOS release
./scripts/build.sh prod both                      # Prod both platforms release
./scripts/build.sh dev android debug              # Dev Android debug (explicit)
```

#### Parameters:
- **flavor**: `dev`, `staging`, `prod`
- **platform**: `android`, `ios`, `both`
- **build_type**: `debug`, `release` (optional, defaults based on flavor)

#### Default Build Types:
- **dev**: debug
- **staging**: debug
- **prod**: release

### Flavor-Specific Scripts

```bash
# Development builds
./scripts/build-dev.sh                    # Dev Android debug
./scripts/build-dev.sh ios                # Dev iOS debug
./scripts/build-dev.sh both release       # Dev both platforms release

# Staging builds
./scripts/build-staging.sh                # Staging Android debug
./scripts/build-staging.sh ios            # Staging iOS debug
./scripts/build-staging.sh both release   # Staging both platforms release

# Production builds
./scripts/build-prod.sh                   # Prod Android release
./scripts/build-prod.sh ios               # Prod iOS release
./scripts/build-prod.sh both              # Prod both platforms release
```

## 🏃 Run Script Usage

```bash
# Basic syntax
./scripts/run.sh <flavor> [device]

# Examples
./scripts/run.sh dev                       # Run dev on default device
./scripts/run.sh staging                   # Run staging on default device
./scripts/run.sh prod                      # Run prod on default device
./scripts/run.sh dev chrome                # Run dev on Chrome
./scripts/run.sh staging iPhone            # Run staging on iPhone simulator
```

## 🔧 What the Scripts Do

### Build Process:
1. **Validate arguments** - Check flavor, platform, and build type
2. **Setup Firebase** - Copy correct Firebase configuration files
3. **Clean environment** - Run `flutter clean` and `flutter pub get`
4. **Build app** - Execute the appropriate Flutter build command
5. **Show results** - Display build output locations

### Run Process:
1. **Setup Firebase** - Copy correct Firebase configuration files
2. **Clean environment** - Run `flutter clean` and `flutter pub get`
3. **Run app** - Execute `flutter run` with correct parameters

## 📱 Platform-Specific Commands

### Android Commands:
```bash
# Debug builds
./scripts/build.sh dev android debug
./scripts/build.sh staging android debug

# Release builds
./scripts/build.sh prod android release
```

### iOS Commands:
```bash
# Debug builds
./scripts/build.sh dev ios debug
./scripts/build.sh staging ios debug

# Release builds
./scripts/build.sh prod ios release
```

### Both Platforms:
```bash
# Build both platforms
./scripts/build.sh dev both debug
./scripts/build.sh staging both debug
./scripts/build.sh prod both release
```

## 🎯 Quick Commands Reference

### Development:
```bash
# Quick dev build
./scripts/build-dev.sh

# Run dev app
./scripts/run.sh dev
```

### Staging:
```bash
# Quick staging build
./scripts/build-staging.sh

# Run staging app
./scripts/run.sh staging
```

### Production:
```bash
# Quick prod build
./scripts/build-prod.sh

# Run prod app
./scripts/run.sh prod
```

## 📂 Output Locations

### Android:
- **Debug APK**: `build/app/outputs/flutter-apk/app-{flavor}-debug.apk`
- **Release APK**: `build/app/outputs/flutter-apk/app-{flavor}-release.apk`

### iOS:
- **Debug**: `build/ios/iphoneos/Runner.app`
- **Release**: `build/ios/iphoneos/Runner.app`

## 🛠️ Troubleshooting

### Script Permission Issues:
```bash
chmod +x scripts/build.sh
chmod +x scripts/build-dev.sh
chmod +x scripts/build-staging.sh
chmod +x scripts/build-prod.sh
chmod +x scripts/run.sh
```

### Firebase Configuration Issues:
```bash
# Check if Firebase configs exist
ls android/app/src/*/google-services.json
ls ios/Runner/Configurations/GoogleService-Info-*.plist

# Manual Firebase setup
./scripts/setup-android-firebase.sh dev
./scripts/setup-firebase.sh dev
```

### Clean Build:
```bash
# Manual clean build
flutter clean
flutter pub get
./scripts/build.sh dev android debug
```

## 🔍 Script Features

### Error Handling:
- ✅ Validates all arguments
- ✅ Checks for required files
- ✅ Stops on first error (`set -e`)
- ✅ Clear error messages

### User Experience:
- ✅ Colored output for better readability
- ✅ Progress indicators
- ✅ Clear success/failure messages
- ✅ Helpful usage information

### Automation:
- ✅ Automatic Firebase setup
- ✅ Automatic environment preparation
- ✅ Automatic build type selection
- ✅ Automatic output location reporting

## 📋 Examples

### Complete Development Workflow:
```bash
# 1. Run development app
./scripts/run.sh dev

# 2. Build development APK
./scripts/build-dev.sh

# 3. Build development for both platforms
./scripts/build-dev.sh both
```

### Complete Production Workflow:
```bash
# 1. Build production Android
./scripts/build-prod.sh android

# 2. Build production iOS
./scripts/build-prod.sh ios

# 3. Build production for both platforms
./scripts/build-prod.sh both
```

### Testing Different Environments:
```bash
# Test all environments
./scripts/run.sh dev
./scripts/run.sh staging
./scripts/run.sh prod
```
