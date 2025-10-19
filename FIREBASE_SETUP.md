# Firebase Configuration Setup

This document explains how to set up Firebase configurations for different app flavors (dev, staging, prod).

## 📁 File Structure

```
android/app/
├── src/
│   ├── dev/
│   │   └── google-services.json          # Dev Firebase config
│   ├── staging/
│   │   └── google-services.json          # Staging Firebase config
│   ├── prod/
│   │   └── google-services.json          # Production Firebase config
│   └── main/
│       └── google-services.json          # Active config (auto-copied)
└── build.gradle.kts                      # Auto-copies config based on flavor

ios/Runner/
├── Configurations/
│   ├── GoogleService-Info-Dev.plist      # Dev Firebase config
│   ├── GoogleService-Info-Staging.plist  # Staging Firebase config
│   ├── GoogleService-Info-Prod.plist     # Production Firebase config
│   └── GoogleService-Info.plist          # Active config (manual copy)
└── Info.plist

scripts/
└── setup-firebase.sh                     # Helper script for iOS config
```

## 🔧 Configuration Details

### Android Configuration
- **Dev**: `com.sona.dev` → "Sona Dev"
- **Staging**: `com.sona.dev` → "Sona Staging"  
- **Production**: `ai.hellosona.app` → "Sona"

### iOS Configuration
- **Debug**: `com.sona.dev` → "Sona Dev"
- **Profile**: `com.sona.dev` → "Sona Staging"
- **Release**: `ai.hellosona.app` → "Sona"

## 🚀 How to Use

### For Android (Manual Setup Required)
Android requires manual configuration before building:

```bash
# Setup Firebase for development
./scripts/setup-android-firebase.sh dev

# Setup Firebase for staging
./scripts/setup-android-firebase.sh staging

# Setup Firebase for production
./scripts/setup-android-firebase.sh prod
```

Then build:
```bash
# Development
flutter build apk --flavor dev --target lib/main_dev.dart

# Staging
flutter build apk --flavor staging --target lib/main_staging.dart

# Production
flutter build apk --flavor prod --target lib/main_prod.dart
```

### For iOS (Manual Setup)
iOS requires manual configuration before building:

```bash
# Setup Firebase for development
./scripts/setup-firebase.sh dev

# Setup Firebase for staging
./scripts/setup-firebase.sh staging

# Setup Firebase for production
./scripts/setup-firebase.sh prod
```

Then build:
```bash
# Development
flutter build ios --debug --target lib/main_dev.dart

# Staging
flutter build ios --profile --target lib/main_staging.dart

# Production
flutter build ios --release --target lib/main_prod.dart
```

## 🔥 Firebase Project Setup

### Current Setup
- **Project ID**: `sona-468808`
- **Project Number**: `223102192321`

### Recommended: Separate Firebase Projects
For better isolation, consider creating separate Firebase projects:

1. **Development Project**: `sona-dev-xxxxx`
2. **Staging Project**: `sona-staging-xxxxx`
3. **Production Project**: `sona-prod-xxxxx`

### Adding New Firebase Projects

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create new projects for each environment
3. Add Android apps with the correct package names:
   - Dev: `com.sona.dev`
   - Staging: `com.sona.dev`
   - Prod: `ai.hellosona.app`
4. Add iOS apps with the correct bundle IDs:
   - Dev: `com.sona.dev`
   - Staging: `com.sona.dev`
   - Prod: `ai.hellosona.app`
5. Download the configuration files
6. Replace the existing files in the appropriate directories

## 🔐 Security Notes

- Firebase configuration files contain sensitive information
- The current setup uses the same Firebase project for all environments
- For production, consider using separate Firebase projects
- Keep your Firebase API keys secure
- Use Firebase Security Rules to restrict access per environment

## 🛠️ Troubleshooting

### Common Issues

1. **Build fails with "No matching client found"**
   - Ensure the correct Firebase config is active
   - Check that package name/bundle ID matches the config

2. **iOS build fails**
   - Run the setup script: `./scripts/setup-firebase.sh <flavor>`
   - Ensure the correct GoogleService-Info.plist is in place

3. **Android build fails**
   - Clean and rebuild: `flutter clean && flutter pub get`
   - Check that the flavor-specific google-services.json exists

### Verification Commands

```bash
# Check current Android config
cat android/app/google-services.json | grep package_name

# Check current iOS config  
cat ios/Runner/GoogleService-Info.plist | grep BUNDLE_ID

# List available Firebase configs
ls android/app/src/*/google-services.json
ls ios/Runner/Configurations/GoogleService-Info-*.plist
```

## 📝 Next Steps

1. **Test all flavors** to ensure Firebase integration works
2. **Set up separate Firebase projects** for better environment isolation
3. **Configure Firebase Security Rules** for each environment
4. **Set up Firebase Analytics** with environment-specific tracking
5. **Configure Firebase Crashlytics** for each environment
