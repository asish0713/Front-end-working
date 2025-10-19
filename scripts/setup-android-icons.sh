#!/bin/bash

# Setup Android Icons Script
# Copies flavor-specific icons to the correct Android mipmap directories

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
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

# Copy icons for a specific flavor
copy_flavor_icons() {
    local flavor=$1
    local source_dir="assets/icons/${flavor}/android"
    local target_dir="android/app/src/${flavor}/res"
    
    print_info "Setting up Android icons for ${flavor} flavor..."
    
    # Check if source directory exists
    if [ ! -d "$source_dir" ]; then
        print_warning "Source directory not found: $source_dir"
        return 1
    fi
    
    # Copy icons to appropriate mipmap directories
    # Using icon-192.png for mdpi (1x), hdpi (1.5x), xhdpi (2x)
    # Using icon-512.png for xxhdpi (3x), xxxhdpi (4x)
    
    # mdpi (48dp = 48px)
    if [ -f "$source_dir/icon-192.png" ]; then
        cp "$source_dir/icon-192.png" "$target_dir/mipmap-mdpi/ic_launcher_${flavor}.png"
        print_success "Copied mdpi icon for ${flavor}"
    fi
    
    # hdpi (72dp = 72px)
    if [ -f "$source_dir/icon-192.png" ]; then
        cp "$source_dir/icon-192.png" "$target_dir/mipmap-hdpi/ic_launcher_${flavor}.png"
        print_success "Copied hdpi icon for ${flavor}"
    fi
    
    # xhdpi (96dp = 96px)
    if [ -f "$source_dir/icon-192.png" ]; then
        cp "$source_dir/icon-192.png" "$target_dir/mipmap-xhdpi/ic_launcher_${flavor}.png"
        print_success "Copied xhdpi icon for ${flavor}"
    fi
    
    # xxhdpi (144dp = 144px)
    if [ -f "$source_dir/icon-512.png" ]; then
        cp "$source_dir/icon-512.png" "$target_dir/mipmap-xxhdpi/ic_launcher_${flavor}.png"
        print_success "Copied xxhdpi icon for ${flavor}"
    fi
    
    # xxxhdpi (192dp = 192px)
    if [ -f "$source_dir/icon-512.png" ]; then
        cp "$source_dir/icon-512.png" "$target_dir/mipmap-xxxhdpi/ic_launcher_${flavor}.png"
        print_success "Copied xxxhdpi icon for ${flavor}"
    fi
    
    print_success "Android icons setup complete for ${flavor}"
}

# Main function
main() {
    print_info "🎨 Setting up Android Flavor Icons"
    print_info "==================================="
    
    # Setup icons for all flavors
    copy_flavor_icons "dev"
    copy_flavor_icons "staging"
    copy_flavor_icons "prod"
    
    echo ""
    print_success "🎉 All Android flavor icons setup complete!"
    print_info "Icons are now available in:"
    print_info "  - android/app/src/dev/res/mipmap-*/"
    print_info "  - android/app/src/staging/res/mipmap-*/"
    print_info "  - android/app/src/prod/res/mipmap-*/"
    echo ""
    print_info "Next steps:"
    print_info "1. Build your app with: flutter build apk --flavor <flavor>"
    print_info "2. Verify different icons appear for each flavor"
}

# Run main function
main "$@"
