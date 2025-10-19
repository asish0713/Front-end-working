#!/bin/bash

# Firebase Configuration Setup Script
# This script helps set up Firebase configurations for different flavors

set -e

echo "🔥 Firebase Configuration Setup"
echo "================================"

# Function to copy Firebase config for Android
setup_android_firebase() {
    local flavor=$1
    local source_file="android/app/src/${flavor}/google-services.json"
    local target_file="android/app/google-services.json"
    
    if [ -f "$source_file" ]; then
        echo "📱 Setting up Android Firebase config for ${flavor}..."
        cp "$source_file" "$target_file"
        echo "✅ Android Firebase config updated for ${flavor}"
        echo "   Source: $source_file"
        echo "   Target: $target_file"
    else
        echo "❌ Firebase config not found for ${flavor}: $source_file"
        echo "Available Android configs:"
        ls -la android/app/src/*/google-services.json 2>/dev/null || echo "   No configs found"
        exit 1
    fi
}

# Function to copy Firebase config for iOS
setup_ios_firebase() {
    local flavor=$1
    local flavor_capitalized=""
    case "$flavor" in
        "dev") flavor_capitalized="Dev" ;;
        "staging") flavor_capitalized="Staging" ;;
        "prod") flavor_capitalized="Prod" ;;
    esac
    local source_file="ios/Runner/Configurations/GoogleService-Info-${flavor_capitalized}.plist"
    local target_file="ios/Runner/GoogleService-Info.plist"
    
    if [ -f "$source_file" ]; then
        echo "🍎 Setting up iOS Firebase config for ${flavor}..."
        cp "$source_file" "$target_file"
        echo "✅ iOS Firebase config updated for ${flavor}"
    else
        echo "❌ Firebase config not found for ${flavor}: $source_file"
        exit 1
    fi
}

# Main function
main() {
    local flavor=$1
    
    if [ -z "$flavor" ]; then
        echo "Usage: $0 <flavor>"
        echo "Available flavors: dev, staging, prod"
        exit 1
    fi
    
    case $flavor in
        dev|staging|prod)
            echo "Setting up Firebase for ${flavor} environment..."
            setup_android_firebase "$flavor"
            setup_ios_firebase "$flavor"
            echo ""
            echo "🎉 Firebase configuration setup complete for ${flavor}!"
            echo ""
            echo "Next steps:"
            echo "1. Run: flutter clean"
            echo "2. Run: flutter pub get"
            echo "3. Build your app with the appropriate flavor"
            ;;
        *)
            echo "❌ Invalid flavor: $flavor"
            echo "Available flavors: dev, staging, prod"
            exit 1
            ;;
    esac
}

main "$@"
