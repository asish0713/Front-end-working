#!/bin/bash

# Setup Custom Icons Script
# Helps you replace generated icons with your custom designs

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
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

# Function to show usage
show_usage() {
    echo "🎨 Custom Icon Setup Script"
    echo "=========================="
    echo ""
    echo "Usage: $0 [flavor] [source_dir]"
    echo ""
    echo "Arguments:"
    echo "  flavor     : dev, staging, prod, or all"
    echo "  source_dir : Directory containing your custom icons (optional)"
    echo ""
    echo "Examples:"
    echo "  $0 dev assets/custom-icons/dev"
    echo "  $0 all assets/custom-icons"
    echo "  $0 prod                    # Will prompt for source directory"
    echo ""
    echo "Directory structure expected:"
    echo "  source_dir/"
    echo "    android/"
    echo "      icon-192.png"
    echo "      icon-512.png"
    echo "      icon-1024.png"
    echo "      adaptive-icon-foreground.png"
    echo "    ios/"
    echo "      icon-1024.png"
    echo "      icon-167.png"
    echo "      icon-180.png"
}

# Validate icon file
validate_icon() {
    local file_path=$1
    local expected_size=$2
    
    if [ ! -f "$file_path" ]; then
        print_error "Icon file not found: $file_path"
        return 1
    fi
    
    # Check if it's a valid image file
    if ! file "$file_path" | grep -q "PNG image"; then
        print_error "Invalid PNG file: $file_path"
        return 1
    fi
    
    # Check dimensions if ImageMagick is available
    if command -v magick &> /dev/null; then
        local dimensions=$(magick "$file_path" -format "%wx%h" info:)
        if [ "$dimensions" != "${expected_size}x${expected_size}" ]; then
            print_warning "Icon dimensions ($dimensions) don't match expected (${expected_size}x${expected_size}): $file_path"
        fi
    fi
    
    return 0
}

# Copy custom icons for a specific flavor
copy_custom_icons() {
    local flavor=$1
    local source_dir=$2
    
    print_info "Setting up custom icons for ${flavor} flavor..."
    
    # Check if source directory exists
    if [ ! -d "$source_dir" ]; then
        print_error "Source directory not found: $source_dir"
        return 1
    fi
    
    local target_dir="assets/icons/${flavor}"
    
    # Create target directories if they don't exist
    mkdir -p "$target_dir/android"
    mkdir -p "$target_dir/ios"
    
    # Copy Android icons
    print_info "Copying Android icons..."
    
    local android_icons=(
        "icon-192.png:192"
        "icon-512.png:512" 
        "icon-1024.png:1024"
        "adaptive-icon-foreground.png:108"
    )
    
    for icon_info in "${android_icons[@]}"; do
        local filename=$(echo "$icon_info" | cut -d: -f1)
        local size=$(echo "$icon_info" | cut -d: -f2)
        local source_file="$source_dir/android/$filename"
        local target_file="$target_dir/android/$filename"
        
        if validate_icon "$source_file" "$size"; then
            cp "$source_file" "$target_file"
            print_success "Copied Android icon: $filename"
        else
            print_error "Failed to copy Android icon: $filename"
            return 1
        fi
    done
    
    # Copy iOS icons
    print_info "Copying iOS icons..."
    
    local ios_icons=(
        "icon-1024.png:1024"
        "icon-167.png:167"
        "icon-180.png:180"
    )
    
    for icon_info in "${ios_icons[@]}"; do
        local filename=$(echo "$icon_info" | cut -d: -f1)
        local size=$(echo "$icon_info" | cut -d: -f2)
        local source_file="$source_dir/ios/$filename"
        local target_file="$target_dir/ios/$filename"
        
        if validate_icon "$source_file" "$size"; then
            cp "$source_file" "$target_file"
            print_success "Copied iOS icon: $filename"
        else
            print_error "Failed to copy iOS icon: $filename"
            return 1
        fi
    done
    
    print_success "Custom icons setup complete for ${flavor}"
}

# Main function
main() {
    local flavor=${1:-""}
    local source_dir=${2:-""}
    
    # Show usage if no arguments provided
    if [ -z "$flavor" ]; then
        show_usage
        exit 1
    fi
    
    # Validate flavor
    case $flavor in
        dev|staging|prod|all)
            ;;
        *)
            print_error "Invalid flavor: $flavor"
            show_usage
            exit 1
            ;;
    esac
    
    print_info "🎨 Setting up Custom Icons"
    print_info "=========================="
    echo ""
    
    # Handle different flavor options
    if [ "$flavor" = "all" ]; then
        # Setup all flavors
        local flavors=("dev" "staging" "prod")
        
        for f in "${flavors[@]}"; do
            local flavor_source_dir=""
            
            if [ -n "$source_dir" ]; then
                flavor_source_dir="$source_dir/$f"
            else
                echo ""
                print_info "Enter source directory for ${f} icons:"
                read -p "> " flavor_source_dir
            fi
            
            if [ -n "$flavor_source_dir" ]; then
                copy_custom_icons "$f" "$flavor_source_dir"
            else
                print_warning "Skipping ${f} - no source directory provided"
            fi
        done
    else
        # Setup single flavor
        if [ -z "$source_dir" ]; then
            echo ""
            print_info "Enter source directory for ${flavor} icons:"
            read -p "> " source_dir
        fi
        
        if [ -n "$source_dir" ]; then
            copy_custom_icons "$flavor" "$source_dir"
        else
            print_error "No source directory provided"
            exit 1
        fi
    fi
    
    echo ""
    print_success "🎉 Custom icon setup complete!"
    echo ""
    print_info "Next steps:"
    print_info "1. Run: ./scripts/setup-android-icons.sh"
    print_info "2. Run: ./scripts/setup-ios-icons.sh"
    print_info "3. Build your app: flutter build apk --flavor <flavor>"
    print_info "4. Test the different icons on your device"
}

# Run main function with all arguments
main "$@"
