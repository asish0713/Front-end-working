#!/bin/bash

# Android Firebase Configuration Setup Script
# This script copies the correct Firebase configuration for Android builds

set -e

echo "🔥 Setting up Android Firebase Configuration"
echo "============================================="

# Function to copy Firebase config for Android
setup_android_firebase() {
    local flavor=$1
    local source_file="android/app/src/${flavor}/google-services.json"
    local target_file="android/app/google-services.json"
    
    if [ -f "$source_file" ]; then
        echo "📱 Copying Android Firebase config for ${flavor}..."
        cp "$source_file" "$target_file"
        echo "✅ Android Firebase config updated for ${flavor}"
        echo "   Source: $source_file"
        echo "   Target: $target_file"
    else
        echo "❌ Firebase config not found for ${flavor}: $source_file"
        echo "Available configs:"
        ls -la android/app/src/*/google-services.json 2>/dev/null || echo "   No configs found"
        exit 1
    fi
}

# Main function
main() {
    local flavor=$1
    
    if [ -z "$flavor" ]; then
        echo "Usage: $0 <flavor>"
        echo "Available flavors: dev, staging, prod"
        echo ""
        echo "Examples:"
        echo "  $0 dev      # Setup for development"
        echo "  $0 staging  # Setup for staging"
        echo "  $0 prod     # Setup for production"
        exit 1
    fi
    
    case $flavor in
        dev|staging|prod)
            echo "Setting up Android Firebase for ${flavor} environment..."
            setup_android_firebase "$flavor"
            echo ""
            echo "🎉 Android Firebase configuration setup complete for ${flavor}!"
            echo ""
            echo "Next steps:"
            echo "1. Run: flutter clean"
            echo "2. Run: flutter pub get"
            echo "3. Build your app: flutter build apk --flavor ${flavor} --target lib/main_${flavor}.dart"
            ;;
        *)
            echo "❌ Invalid flavor: $flavor"
            echo "Available flavors: dev, staging, prod"
            exit 1
            ;;
    esac
}

main "$@"
