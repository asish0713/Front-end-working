#!/bin/bash

# Setup All Icons Script
# Sets up icons for all flavors and platforms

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

# Function to show usage
show_usage() {
    echo "🎨 Sona Mobile Icon Setup Script"
    echo "================================"
    echo ""
    echo "Usage: $0 [platform]"
    echo ""
    echo "Arguments:"
    echo "  platform : android, ios, both (optional, defaults to both)"
    echo ""
    echo "Examples:"
    echo "  $0                    # Setup icons for both platforms"
    echo "  $0 android            # Setup Android icons only"
    echo "  $0 ios                # Setup iOS icons only"
    echo "  $0 both               # Setup icons for both platforms"
    echo ""
    echo "This script will:"
    echo "  1. Generate flavor-specific icons with color variations"
    echo "  2. Copy icons to the correct platform directories"
    echo "  3. Set up proper icon configurations"
    echo ""
    echo "For custom icons instead of color variations, use:"
    echo "  ./scripts/setup-custom-icons.sh"
}

# Main function
main() {
    local platform=${1:-both}
    
    # Validate platform
    case $platform in
        android|ios|both)
            ;;
        *)
            print_warning "Invalid platform: $platform"
            show_usage
            exit 1
            ;;
    esac
    
    print_info "🎨 Setting up icons for $platform platform(s)"
    print_info "=============================================="
    echo ""
    
    # Generate flavor icons if they don't exist
    if [ ! -d "assets/icons/dev" ] || [ ! -d "assets/icons/staging" ] || [ ! -d "assets/icons/prod" ]; then
        print_info "Generating flavor-specific icons..."
        if [ -f "scripts/generate-flavor-icons.sh" ]; then
            ./scripts/generate-flavor-icons.sh
            print_success "Flavor icons generated"
        else
            print_warning "Icon generation script not found, skipping..."
        fi
    else
        print_success "Flavor icons already exist"
    fi
    
    # Setup Android icons
    if [ "$platform" = "android" ] || [ "$platform" = "both" ]; then
        print_info "Setting up Android icons..."
        if [ -f "scripts/setup-android-icons.sh" ]; then
            ./scripts/setup-android-icons.sh
            print_success "Android icons setup complete"
        else
            print_warning "Android icon setup script not found"
        fi
    fi
    
    # Setup iOS icons
    if [ "$platform" = "ios" ] || [ "$platform" = "both" ]; then
        print_info "Setting up iOS icons..."
        if [ -f "scripts/setup-ios-icons.sh" ]; then
            ./scripts/setup-ios-icons.sh
            print_success "iOS icons setup complete"
        else
            print_warning "iOS icon setup script not found"
        fi
    fi
    
    echo ""
    print_success "🎉 Icon setup complete for $platform!"
    echo ""
    print_info "Icon themes:"
    print_info "  🟢 Development: Green theme (#4CAF50)"
    print_info "  🟠 Staging: Orange theme (#FF9800)"
    print_info "  🔵 Production: Blue theme (#2196F3)"
    echo ""
    print_info "Next steps:"
    print_info "1. Build your app: ./scripts/build.sh <flavor> <platform>"
    print_info "2. Run your app: ./scripts/run.sh <flavor>"
    print_info "3. Verify different icons appear for each flavor"
}

# Run main function with all arguments
main "$@"
