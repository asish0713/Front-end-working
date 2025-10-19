#!/bin/bash

# Universal Build Script for Sona Mobile
# Supports all flavors (dev, staging, prod) and platforms (android, ios)

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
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

# Function to show usage
show_usage() {
    echo "🚀 Sona Mobile Build Script"
    echo "=========================="
    echo ""
    echo "Usage: $0 <flavor> <platform> [build_type]"
    echo ""
    echo "Arguments:"
    echo "  flavor     : dev, staging, prod"
    echo "  platform   : android, ios, both"
    echo "  build_type : debug, release (optional, defaults to debug for dev/staging, release for prod)"
    echo ""
    echo "Examples:"
    echo "  $0 dev android                    # Build dev Android debug"
    echo "  $0 staging ios release            # Build staging iOS release"
    echo "  $0 prod both                      # Build prod both platforms release"
    echo "  $0 dev android debug              # Build dev Android debug (explicit)"
    echo ""
    echo "Available flavors:"
    echo "  dev      - Development environment"
    echo "  staging  - Staging environment"
    echo "  prod     - Production environment"
    echo ""
    echo "Available platforms:"
    echo "  android  - Android APK and App Bundle"
    echo "  ios      - iOS app and IPA"
    echo "  both     - Both Android and iOS"
    echo ""
    echo "Build types:"
    echo "  debug    - Debug build (default for dev/staging)"
    echo "  release  - Release build (default for prod)"
}

# Function to setup Firebase for flavor
setup_firebase() {
    local flavor=$1
    local platform=$2
    
    print_info "Setting up Firebase for ${flavor} environment..."
    
    if [ "$platform" = "android" ] || [ "$platform" = "both" ]; then
        if [ -f "scripts/setup-android-firebase.sh" ]; then
            ./scripts/setup-android-firebase.sh "$flavor"
        else
            print_error "Android Firebase setup script not found"
            exit 1
        fi
    fi
    
    if [ "$platform" = "ios" ] || [ "$platform" = "both" ]; then
        if [ -f "scripts/setup-ios-firebase.sh" ]; then
            ./scripts/setup-ios-firebase.sh "$flavor"
        else
            print_error "iOS Firebase setup script not found"
            exit 1
        fi
    fi
    
    print_success "Firebase setup complete for ${flavor}"
}

# Function to setup icons for flavor
setup_icons() {
    local flavor=$1
    local platform=$2
    
    print_info "Setting up icons for ${flavor} environment..."
    
    if [ "$platform" = "android" ] || [ "$platform" = "both" ]; then
        if [ -f "scripts/setup-android-icons.sh" ]; then
            print_info "Setting up Android icons for ${flavor}..."
            ./scripts/setup-android-icons.sh
            print_success "Android icons setup complete for ${flavor}"
        else
            print_warning "Android icon setup script not found, skipping..."
        fi
    fi
    
    if [ "$platform" = "ios" ] || [ "$platform" = "both" ]; then
        if [ -f "scripts/setup-ios-icons.sh" ]; then
            print_info "Setting up iOS icons for ${flavor}..."
            ./scripts/setup-ios-icons.sh
            print_success "iOS icons setup complete for ${flavor}"
        else
            print_warning "iOS icon setup script not found, skipping..."
        fi
    fi
    
    print_success "Icon setup complete for ${flavor}"
}

# Function to clean and prepare
clean_and_prepare() {
    print_info "Cleaning and preparing build environment..."
    
    # Clean Flutter
    flutter clean
    
    # Get dependencies
    flutter pub get
    
    print_success "Build environment prepared"
}

# Function: Copy file if exists
copy_output() {
  local src_file="$1"
  local dest_dir="$2"

  if [ -f "$src_file" ]; then
    cp "$src_file" "$dest_dir"
    echo "✅ Copied: $(basename "$src_file")"
  else
    echo "⚠️ File not found: $src_file"
  fi
}

# Function to build Android
build_android() {
    local flavor=$1
    local build_type=$2
    
    print_info "Building Android ${flavor} ${build_type}..."
    
    # Build APK
    local apk_cmd="flutter build apk --flavor ${flavor} --target lib/main_${flavor}.dart"
    
    if [ "$build_type" = "release" ]; then
        apk_cmd="${apk_cmd} --release"
    else
        apk_cmd="${apk_cmd} --debug"
    fi
    
    print_info "Running: ${apk_cmd}"
    eval "$apk_cmd"
    copy_output "build/app/outputs/flutter-apk/app-$flavor-release.apk" "$target_dir/"
    
    print_success "Android APK ${flavor} ${build_type} build complete"
    
    # Build App Bundle
    local bundle_cmd="flutter build appbundle --flavor ${flavor} --target lib/main_${flavor}.dart"
    
    if [ "$build_type" = "release" ]; then
        bundle_cmd="${bundle_cmd} --release"
    else
        bundle_cmd="${bundle_cmd} --debug"
    fi
    
    print_info "Running: ${bundle_cmd}"
    eval "$bundle_cmd"
    copy_output "build/app/outputs/bundle/${flavor}Release/app-$flavor-release.aab" "$target_dir/"
    
    print_success "Android App Bundle ${flavor} ${build_type} build complete"
}

# Function to build iOS
build_ios() {
    local flavor=$1
    local build_type=$2
    
    print_info "Building iOS ${flavor} ${build_type}..."
    
    # Build iOS app
    local ios_cmd="flutter build ios --target lib/main_${flavor}.dart"
    
    if [ "$build_type" = "release" ]; then
        ios_cmd="${ios_cmd} --release"
    else
        ios_cmd="${ios_cmd} --debug"
    fi
    
    print_info "Running: ${ios_cmd}"
    eval "$ios_cmd"
    
    print_success "iOS app ${flavor} ${build_type} build complete"
    
    # Build IPA
    local ipa_cmd="flutter build ipa --target lib/main_${flavor}.dart"
    
    if [ "$build_type" = "release" ]; then
        ipa_cmd="${ipa_cmd} --release"
    else
        ipa_cmd="${ipa_cmd} --debug"
    fi
    
    print_info "Running: ${ipa_cmd}"
    eval "$ipa_cmd"
    copy_output build/ios/ipa/*.ipa "$target_dir/"
    
    print_success "iOS IPA ${flavor} ${build_type} build complete"
}

# Function to determine default build type
get_default_build_type() {
    local flavor=$1
    case $flavor in
        prod)
            echo "release"
            ;;
        *)
            echo "debug"
            ;;
    esac
}

# Main function
main() {
    # Check arguments
    if [ $# -lt 2 ]; then
        show_usage
        exit 1
    fi
    
    local flavor=$1
    local platform=$2
    local build_type=${3:-$(get_default_build_type "$flavor")}
    local target_dir="artifacts"
    
    # Validate flavor
    case $flavor in
        dev|staging|prod)
            ;;
        *)
            print_error "Invalid flavor: $flavor"
            echo "Available flavors: dev, staging, prod"
            exit 1
            ;;
    esac
    
    # Validate platform
    case $platform in
        android|ios|both)
            ;;
        *)
            print_error "Invalid platform: $platform"
            echo "Available platforms: android, ios, both"
            exit 1
            ;;
    esac
    
    # Validate build type
    case $build_type in
        debug|release)
            ;;
        *)
            print_error "Invalid build type: $build_type"
            echo "Available build types: debug, release"
            exit 1
            ;;
    esac
    
    print_info "Starting build process..."
    print_info "Flavor: $flavor"
    print_info "Platform: $platform"
    print_info "Build Type: $build_type"
    echo ""
    
    # Setup Firebase
    setup_firebase "$flavor" "$platform"
    
    # Setup Icons
    setup_icons "$flavor" "$platform"
    
    # Clean and prepare
    clean_and_prepare

     # Create target directories if they don't exist
    mkdir -p "$target_dir"
    
    # Build based on platform
    case $platform in
        android)
            build_android "$flavor" "$build_type"
            ;;
        ios)
            build_ios "$flavor" "$build_type"
            ;;
        both)
            build_android "$flavor" "$build_type"
            echo ""
            build_ios "$flavor" "$build_type"
            ;;
    esac
    
    echo ""
    print_success "🎉 Build process complete!"
    print_info "Flavor: $flavor"
    print_info "Platform: $platform"
    print_info "Build Type: $build_type"
    
    # Show output locations
    if [ "$platform" = "android" ] || [ "$platform" = "both" ]; then
        print_info "Android APK location: build/app/outputs/flutter-apk/"
        print_info "Android App Bundle location: build/app/outputs/bundle/"
        print_info "Android APK and App Bundle location: artifacts/"
    fi
    
    if [ "$platform" = "ios" ] || [ "$platform" = "both" ]; then
        print_info "IOS App location: build/ios/iphoneos/"
        print_info "IOS IPA location: build/ios/ipa/"
        print_info "IOS App and IPA location: artifacts/"
    fi
}

# Run main function with all arguments
main "$@"
