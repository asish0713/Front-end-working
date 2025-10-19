#!/bin/bash

# Setup iOS Icons Script
# Creates flavor-specific icon sets and copies icons to the correct locations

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

# Create Contents.json for a flavor
create_contents_json() {
    local flavor=$1
    local flavor_capitalized=""
    case "$flavor" in
        "dev") flavor_capitalized="Dev" ;;
        "staging") flavor_capitalized="Staging" ;;
        "prod") flavor_capitalized="Prod" ;;
    esac
    local contents_file="ios/Runner/Assets.xcassets/AppIcon-${flavor_capitalized}.appiconset/Contents.json"
    
    print_info "Creating Contents.json for ${flavor} flavor..."
    
    cat > "$contents_file" << EOF
{
  "images" : [
    {
      "size" : "20x20",
      "idiom" : "iphone",
      "filename" : "Icon-App-20x20@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "20x20",
      "idiom" : "iphone",
      "filename" : "Icon-App-20x20@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "40x40",
      "idiom" : "iphone",
      "filename" : "Icon-App-40x40@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "40x40",
      "idiom" : "iphone",
      "filename" : "Icon-App-40x40@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "60x60",
      "idiom" : "iphone",
      "filename" : "Icon-App-60x60@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "60x60",
      "idiom" : "iphone",
      "filename" : "Icon-App-60x60@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "20x20",
      "idiom" : "ipad",
      "filename" : "Icon-App-20x20@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "20x20",
      "idiom" : "ipad",
      "filename" : "Icon-App-20x20@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "29x29",
      "idiom" : "ipad",
      "filename" : "Icon-App-29x29@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "29x29",
      "idiom" : "ipad",
      "filename" : "Icon-App-29x29@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "40x40",
      "idiom" : "ipad",
      "filename" : "Icon-App-40x40@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "40x40",
      "idiom" : "ipad",
      "filename" : "Icon-App-40x40@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "76x76",
      "idiom" : "ipad",
      "filename" : "Icon-App-76x76@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "76x76",
      "idiom" : "ipad",
      "filename" : "Icon-App-76x76@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "83.5x83.5",
      "idiom" : "ipad",
      "filename" : "Icon-App-83.5x83.5@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "1024x1024",
      "idiom" : "ios-marketing",
      "filename" : "Icon-App-1024x1024@1x.png",
      "scale" : "1x"
    }
  ],
  "info" : {
    "version" : 1,
    "author" : "xcode"
  }
}
EOF
    
    print_success "Created Contents.json for ${flavor}"
}

# Copy icons for a specific flavor
copy_flavor_icons() {
    local flavor=$1
    local flavor_capitalized=""
    case "$flavor" in
        "dev") flavor_capitalized="Dev" ;;
        "staging") flavor_capitalized="Staging" ;;
        "prod") flavor_capitalized="Prod" ;;
    esac
    local source_dir="assets/icons/${flavor}/ios"
    local target_dir="ios/Runner/Assets.xcassets/AppIcon-${flavor_capitalized}.appiconset"
    
    print_info "Setting up iOS icons for ${flavor} flavor..."
    
    # Check if source directory exists
    if [ ! -d "$source_dir" ]; then
        print_warning "Source directory not found: $source_dir"
        return 1
    fi
    
    # Copy icons to appropriate locations
    # Using the generated iOS icons from our flavor generation script
    
    # iPhone icons
    if [ -f "$source_dir/icon-180.png" ]; then
        cp "$source_dir/icon-180.png" "$target_dir/Icon-App-60x60@3x.png"  # 180x180
        print_success "Copied iPhone 3x icon for ${flavor}"
    fi
    
    if [ -f "$source_dir/icon-180.png" ]; then
        # Resize for 2x (120x120)
        magick "$source_dir/icon-180.png" -resize 120x120 "$target_dir/Icon-App-60x60@2x.png"
        print_success "Copied iPhone 2x icon for ${flavor}"
    fi
    
    # iPad icons
    if [ -f "$source_dir/icon-167.png" ]; then
        cp "$source_dir/icon-167.png" "$target_dir/Icon-App-83.5x83.5@2x.png"  # 167x167
        print_success "Copied iPad Pro icon for ${flavor}"
    fi
    
    if [ -f "$source_dir/icon-167.png" ]; then
        # Resize for iPad 76x76@2x (152x152)
        magick "$source_dir/icon-167.png" -resize 152x152 "$target_dir/Icon-App-76x76@2x.png"
        print_success "Copied iPad 76x76@2x icon for ${flavor}"
    fi
    
    if [ -f "$source_dir/icon-167.png" ]; then
        # Resize for iPad 76x76@1x (76x76)
        magick "$source_dir/icon-167.png" -resize 76x76 "$target_dir/Icon-App-76x76@1x.png"
        print_success "Copied iPad 76x76@1x icon for ${flavor}"
    fi
    
    # App Store icon
    if [ -f "$source_dir/icon-1024.png" ]; then
        cp "$source_dir/icon-1024.png" "$target_dir/Icon-App-1024x1024@1x.png"
        print_success "Copied App Store icon for ${flavor}"
    fi
    
    # Generate smaller icons from the 1024x1024 icon
    if [ -f "$source_dir/icon-1024.png" ]; then
        # 40x40@3x (120x120)
        magick "$source_dir/icon-1024.png" -resize 120x120 "$target_dir/Icon-App-40x40@3x.png"
        # 40x40@2x (80x80)
        magick "$source_dir/icon-1024.png" -resize 80x80 "$target_dir/Icon-App-40x40@2x.png"
        # 40x40@1x (40x40)
        magick "$source_dir/icon-1024.png" -resize 40x40 "$target_dir/Icon-App-40x40@1x.png"
        # 29x29@3x (87x87)
        magick "$source_dir/icon-1024.png" -resize 87x87 "$target_dir/Icon-App-29x29@3x.png"
        # 29x29@2x (58x58)
        magick "$source_dir/icon-1024.png" -resize 58x58 "$target_dir/Icon-App-29x29@2x.png"
        # 29x29@1x (29x29)
        magick "$source_dir/icon-1024.png" -resize 29x29 "$target_dir/Icon-App-29x29@1x.png"
        # 20x20@3x (60x60)
        magick "$source_dir/icon-1024.png" -resize 60x60 "$target_dir/Icon-App-20x20@3x.png"
        # 20x20@2x (40x40)
        magick "$source_dir/icon-1024.png" -resize 40x40 "$target_dir/Icon-App-20x20@2x.png"
        # 20x20@1x (20x20)
        magick "$source_dir/icon-1024.png" -resize 20x20 "$target_dir/Icon-App-20x20@1x.png"
        print_success "Generated all smaller icons for ${flavor}"
    fi
    
    print_success "iOS icons setup complete for ${flavor}"
}

# Main function
main() {
    print_info "🍎 Setting up iOS Flavor Icons"
    print_info "==============================="
    
    # Setup icons for all flavors
    for flavor in "dev" "staging" "prod"; do
        create_contents_json "$flavor"
        copy_flavor_icons "$flavor"
    done
    
    echo ""
    print_success "🎉 All iOS flavor icons setup complete!"
    print_info "Icon sets are now available in:"
    print_info "  - ios/Runner/Assets.xcassets/AppIcon-Dev.appiconset/"
    print_info "  - ios/Runner/Assets.xcassets/AppIcon-Staging.appiconset/"
    print_info "  - ios/Runner/Assets.xcassets/AppIcon-Prod.appiconset/"
    echo ""
    print_info "Next steps:"
    print_info "1. Update Xcode project to use flavor-specific icon sets"
    print_info "2. Build your app with: flutter build ios --flavor <flavor>"
    print_info "3. Verify different icons appear for each flavor"
}

# Run main function
main "$@"
