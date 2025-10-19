#!/bin/bash

# Sona Mobile (No Keyboard) Repository Setup Script
# This script creates a clean version without the SonaKeyboard extension

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Configuration
SOURCE_DIR="$(pwd)"
TARGET_DIR="../sona-mobile-no-keyboard"
REPO_URL="https://github.com/asish0713/Sona-Mobile-No-Keyboard.git"

print_info "🚀 Setting up Sona Mobile (No Keyboard) repository..."
echo ""

# Create target directory
if [ -d "$TARGET_DIR" ]; then
    print_warning "Target directory already exists. Removing..."
    rm -rf "$TARGET_DIR"
fi

mkdir -p "$TARGET_DIR"
cd "$TARGET_DIR"

# Initialize git repository
print_info "Initializing Git repository..."
git init
git remote add origin "$REPO_URL"

# Copy project files (excluding keyboard-related files)
print_info "Copying project files..."
cd "$SOURCE_DIR"

# Files and directories to exclude
EXCLUDE_PATTERNS=(
    "ios/SonaKeyboard"
    "ios/SonaKeyboard/**"
    "build/"
    ".dart_tool/"
    ".flutter-plugins"
    ".flutter-plugins-dependencies"
    ".packages"
    "ios/Pods/"
    "ios/build/"
    "android/build/"
    "android/.gradle/"
    "android/app/build/"
    "**/.DS_Store"
    "ios/Runner.xcworkspace/xcuserdata/"
    "ios/Runner.xcodeproj/xcuserdata/"
    "*.log"
)

# Create rsync exclude file
EXCLUDE_FILE="/tmp/rsync_exclude_$$"
for pattern in "${EXCLUDE_PATTERNS[@]}"; do
    echo "$pattern" >> "$EXCLUDE_FILE"
done

# Copy files with exclusions
rsync -av --exclude-from="$EXCLUDE_FILE" \
    --exclude="ios/SonaKeyboard/" \
    --exclude="build/" \
    --exclude=".dart_tool/" \
    --exclude="ios/Pods/" \
    --exclude="android/build/" \
    --exclude="android/.gradle/" \
    . "$TARGET_DIR/"

# Clean up temporary file
rm -f "$EXCLUDE_FILE"

cd "$TARGET_DIR"

print_success "Project files copied successfully"

# Create .gitignore if it doesn't exist or update it
print_info "Creating/updating .gitignore..."
cat > .gitignore << 'EOF'
# Miscellaneous
*.class
*.log
*.pyc
*.swp
.DS_Store
.atom/
.buildlog/
.history
.svn/
migrate_working_dir/

# IntelliJ related
*.iml
*.ipr
*.iws
.idea/

# The .vscode folder contains launch configuration and tasks you configure in
# VS Code which you may wish to be included in version control, so this line
# is commented out by default.
#.vscode/

# Flutter/Dart/Pub related
**/doc/api/
**/ios/Flutter/.last_build_id
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
.pub-cache/
.pub/
/build/

# Symbolication related
app.*.symbols

# Obfuscation related
app.*.map.json

# Android Studio will place build artifacts here
/android/app/debug
/android/app/profile
/android/app/release

# iOS/XCode related
**/ios/**/*.mode1v3
**/ios/**/*.mode2v3
**/ios/**/*.moved-aside
**/ios/**/*.pbxuser
**/ios/**/*.perspectivev3
**/ios/**/*sync/
**/ios/**/.sconsign.dblite
**/ios/**/.tags*
**/ios/**/.vagrant/
**/ios/**/DerivedData/
**/ios/**/Icon?
**/ios/**/Pods/
**/ios/**/.symlinks/
**/ios/**/profile
**/ios/**/xcuserdata
**/ios/.generated/
**/ios/Flutter/.last_build_id
**/ios/Flutter/Flutter.framework
**/ios/Flutter/Flutter.podspec
**/ios/Flutter/Generated.xcconfig
**/ios/Flutter/ephemeral/
**/ios/Flutter/app.flx
**/ios/Flutter/app.zip
**/ios/Flutter/flutter_assets/
**/ios/Flutter/flutter_export_environment.sh
**/ios/ServiceDefinitions.json
**/ios/Runner/GeneratedPluginRegistrant.*

# macOS
**/macos/Flutter/GeneratedPluginRegistrant.swift

# Coverage
coverage/

# Environment files
*.env
!assets/env/.env.example

# Firebase configurations (template files should remain)
google-services.json
GoogleService-Info.plist

# Build outputs
artifacts/
*.apk
*.aab
*.ipa
*.app

# Key files
android/key.properties
ios/Runner/GoogleService-Info.plist

# Generated files
**/*.g.dart
**/*.freezed.dart
**/*.mocks.dart
lib/gen/

# Platform specific
.vscode/
.gradle/
android/app/build/
android/build/
ios/build/
linux/build/
macos/build/
web/build/
windows/build/
EOF

print_success ".gitignore created"

# Clean up iOS project references to SonaKeyboard
print_info "Cleaning iOS project configuration..."

# We'll create a new version without keyboard references
if [ -f "ios/Runner.xcodeproj/project.pbxproj" ]; then
    print_info "Removing SonaKeyboard references from Xcode project..."
    
    # Create backup
    cp "ios/Runner.xcodeproj/project.pbxproj" "ios/Runner.xcodeproj/project.pbxproj.backup"
    
    # Remove lines containing SonaKeyboard
    sed '/SonaKeyboard/d' "ios/Runner.xcodeproj/project.pbxproj.backup" > "ios/Runner.xcodeproj/project.pbxproj"
    
    print_success "Cleaned iOS project configuration"
fi

# Create environment template files
print_info "Creating environment template files..."
mkdir -p assets/env

cat > assets/env/.env.example << 'EOF'
# API Configuration
API_BASE_URL=https://your-api-url.com

# Firebase Configuration
FIREBASE_PROJECT_ID=your-firebase-project

# App Configuration
DEBUG_MODE=true
APP_NAME=Sona Mobile
EOF

# Copy existing env files if they exist
for env in dev staging prod; do
    if [ -f "../sona-mobile/assets/env/.env.$env" ]; then
        cp "../sona-mobile/assets/env/.env.$env" "assets/env/.env.$env"
        print_success "Copied .env.$env"
    fi
done

# Create a simplified README
print_info "Creating README.md..."
cat > README.md << 'EOF'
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
EOF

print_success "README.md created"

# Create initial commit
print_info "Creating initial commit..."
git add .
git commit -m "Initial commit: Sona Mobile (No Keyboard)

- Clean Flutter project without keyboard extension
- Multi-flavor support (dev, staging, prod)
- Automated build scripts
- iOS schemes for each flavor
- Firebase integration per environment
- Comprehensive documentation

This version removes the SonaKeyboard extension complexity while 
maintaining all core functionality and build automation."

print_success "Initial commit created"

# Push to repository
print_info "Pushing to GitHub repository..."
git branch -M main

# Check if we can push
if git push -u origin main; then
    print_success "Successfully pushed to GitHub!"
else
    print_warning "Could not push automatically. You may need to authenticate."
    print_info "To push manually, run:"
    echo "  cd $TARGET_DIR"
    echo "  git push -u origin main"
fi

echo ""
print_success "🎉 Sona Mobile (No Keyboard) repository setup complete!"
echo ""
print_info "📍 Location: $TARGET_DIR"
print_info "🔗 Repository: $REPO_URL"
echo ""
print_info "Next steps:"
echo "  1. cd $TARGET_DIR"
echo "  2. flutter pub get"
echo "  3. cd ios && pod install && cd .."
echo "  4. Configure your environment files"
echo "  5. flutter run --target lib/main_dev.dart"
echo ""
print_success "Happy coding! 🚀"
EOF