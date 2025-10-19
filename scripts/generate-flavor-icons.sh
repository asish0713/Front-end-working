#!/bin/bash

# Generate Flavor Icons Script
# Creates color variations of the base icon for each flavor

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

# Check if ImageMagick is installed
check_imagemagick() {
    if ! command -v magick &> /dev/null; then
        print_warning "ImageMagick not found. Installing via Homebrew..."
        if command -v brew &> /dev/null; then
            brew install imagemagick
        else
            echo "❌ Please install ImageMagick manually:"
            echo "   macOS: brew install imagemagick"
            echo "   Ubuntu: sudo apt-get install imagemagick"
            echo "   Windows: Download from https://imagemagick.org/"
            exit 1
        fi
    fi
}

# Generate colored icon
generate_colored_icon() {
    local input_file=$1
    local output_file=$2
    local color=$3
    local size=$4
    
    print_info "Generating ${color} icon: ${output_file} (${size}x${size})"
    
    # Create a colored version of the icon using a simpler approach
    # First resize the icon, then apply a color tint
    magick "$input_file" \
        -resize "${size}x${size}" \
        -fill "$color" \
        -colorize 30% \
        "$output_file"
    
    print_success "Generated: ${output_file}"
}

# Generate Android icons for a flavor
generate_android_icons() {
    local flavor=$1
    local color=$2
    local base_icon="assets/icons/base-icon.png"
    
    print_info "Generating Android icons for ${flavor} (${color})"
    
    # Android icon sizes
    local sizes=("192" "512" "1024")
    
    for size in "${sizes[@]}"; do
        local output_file="assets/icons/${flavor}/android/icon-${size}.png"
        generate_colored_icon "$base_icon" "$output_file" "$color" "$size"
    done
    
    # Generate adaptive icon foreground (108x108)
    local adaptive_output="assets/icons/${flavor}/android/adaptive-icon-foreground.png"
    generate_colored_icon "$base_icon" "$adaptive_output" "$color" "108"
    
    print_success "Android icons generated for ${flavor}"
}

# Generate iOS icons for a flavor
generate_ios_icons() {
    local flavor=$1
    local color=$2
    local base_icon="assets/icons/base-icon-ios.png"
    
    print_info "Generating iOS icons for ${flavor} (${color})"
    
    # iOS icon sizes
    local sizes=("1024" "180" "167")
    
    for size in "${sizes[@]}"; do
        local output_file="assets/icons/${flavor}/ios/icon-${size}.png"
        generate_colored_icon "$base_icon" "$output_file" "$color" "$size"
    done
    
    print_success "iOS icons generated for ${flavor}"
}

# Main function
main() {
    print_info "🎨 Generating Flavor Icons"
    print_info "=========================="
    
    # Check if base icons exist
    if [ ! -f "assets/icons/base-icon.png" ]; then
        echo "❌ Base Android icon not found: assets/icons/base-icon.png"
        exit 1
    fi
    
    if [ ! -f "assets/icons/base-icon-ios.png" ]; then
        echo "❌ Base iOS icon not found: assets/icons/base-icon-ios.png"
        exit 1
    fi
    
    # Check ImageMagick
    check_imagemagick
    
    # Generate icons for each flavor
    print_info "Generating Development icons (Green theme)..."
    generate_android_icons "dev" "#4CAF50"      # Green
    generate_ios_icons "dev" "#4CAF50"
    
    print_info "Generating Staging icons (Orange theme)..."
    generate_android_icons "staging" "#FF9800"  # Orange
    generate_ios_icons "staging" "#FF9800"
    
    print_info "Generating Production icons (Blue theme)..."
    generate_android_icons "prod" "#2196F3"     # Blue
    generate_ios_icons "prod" "#2196F3"
    
    echo ""
    print_success "🎉 All flavor icons generated successfully!"
    print_info "Icons are ready in:"
    print_info "  - assets/icons/dev/"
    print_info "  - assets/icons/staging/"
    print_info "  - assets/icons/prod/"
    echo ""
    print_info "Next steps:"
    print_info "1. Review the generated icons"
    print_info "2. Replace with custom designs if needed"
    print_info "3. Configure Android and iOS to use flavor-specific icons"
}

# Run main function
main "$@"
