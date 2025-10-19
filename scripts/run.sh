#!/bin/bash

# Run Script for Sona Mobile
# Runs the app in development mode with proper Firebase setup

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

# Function to show usage
show_usage() {
    echo "🏃 Sona Mobile Run Script"
    echo "========================"
    echo ""
    echo "Usage: $0 <flavor> [device]"
    echo ""
    echo "Arguments:"
    echo "  flavor : dev, staging, prod"
    echo "  device : Optional device ID (use 'flutter devices' to see available devices)"
    echo ""
    echo "Examples:"
    echo "  $0 dev                    # Run dev on default device"
    echo "  $0 staging                # Run staging on default device"
    echo "  $0 prod                   # Run prod on default device"
    echo "  $0 dev chrome             # Run dev on Chrome"
    echo "  $0 staging iPhone         # Run staging on iPhone simulator"
    echo ""
    echo "Available flavors:"
    echo "  dev      - Development environment"
    echo "  staging  - Staging environment"
    echo "  prod     - Production environment"
}

# Main function
main() {
    # Check arguments
    if [ $# -lt 1 ]; then
        show_usage
        exit 1
    fi
    
    local flavor=$1
    local device=$2
    
    # Validate flavor
    case $flavor in
        dev|staging|prod)
            ;;
        *)
            echo "❌ Invalid flavor: $flavor"
            echo "Available flavors: dev, staging, prod"
            exit 1
            ;;
    esac
    
    print_info "Setting up and running ${flavor} environment..."
    
    # Setup Firebase for Android (needed for run)
    print_info "Setting up Firebase for ${flavor}..."
    ./scripts/setup-android-firebase.sh "$flavor"
    
    # Setup Icons
    print_info "Setting up icons for ${flavor}..."
    if [ -f "scripts/setup-android-icons.sh" ]; then
        ./scripts/setup-android-icons.sh
        print_success "Android icons setup complete for ${flavor}"
    fi
    
    # Clean and get dependencies
    print_info "Preparing environment..."
    flutter clean
    flutter pub get
    
    # Build run command
    local run_cmd="flutter run --flavor ${flavor} --target lib/main_${flavor}.dart"
    
    if [ -n "$device" ]; then
        run_cmd="${run_cmd} -d ${device}"
    fi
    
    print_info "Running: ${run_cmd}"
    print_success "Starting ${flavor} app..."
    
    # Run the app
    eval "$run_cmd"
}

# Run main function with all arguments
main "$@"
