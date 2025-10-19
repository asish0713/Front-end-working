#!/bin/bash

# iOS Firebase Configuration Setup Script
# This script copies the correct Firebase configuration for iOS builds

set -e

echo "🔥 Setting up iOS Firebase Configuration"
echo "========================================"

# Function to copy Firebase config for iOS
setup_ios_firebase() {
    local flavor=$1
    local source_file="ios/Runner/Configurations/GoogleService-Info-${flavor}.plist"
    local target_file="ios/Runner/GoogleService-Info.plist"
    
    if [ -f "$source_file" ]; then
        echo "📱 Copying iOS Firebase config for ${flavor}..."
        cp "$source_file" "$target_file"
        echo "✅ iOS Firebase config updated for ${flavor}"
        echo "   Source: $source_file"
        echo "   Target: $target_file"
    else
        echo "❌ Firebase config not found for ${flavor}: $source_file"
        echo "Available configs:"
        ls -la ios/Runner/Configurations/GoogleService-Info-*.plist 2>/dev/null || echo "   No configs found"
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
            echo "Setting up iOS Firebase for ${flavor} environment..."
            setup_ios_firebase "$flavor"
            echo ""
            echo "🎉 iOS Firebase configuration setup complete for ${flavor}!"
            echo ""
            echo "Next steps:"
            echo "1. Run: flutter clean"
            echo "2. Run: flutter pub get"
            echo "3. Build your app: flutter build ios --target lib/main_${flavor}.dart"
            ;;
        *)
            echo "❌ Invalid flavor: $flavor"
            echo "Available flavors: dev, staging, prod"
            exit 1
            ;;
    esac
}

main "$@"
