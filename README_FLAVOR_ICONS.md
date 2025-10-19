# Flavor-Specific Icons Setup Guide

This guide explains how to set up completely different icons for each app flavor (dev, staging, prod) instead of just color variations.

## Current Setup

The current system uses color-tinted versions of the same base icon:
- **Dev**: Teal/cyan tinted icon
- **Staging**: Orange tinted icon  
- **Prod**: Blue tinted icon

## Why Use Different Icons?

Color tinting might not provide enough visual distinction, especially on different device themes or when the base icon doesn't respond well to color changes. Using completely different icons ensures clear visual separation between environments.

## Directory Structure

```
assets/icons/
├── base-icon.png          # Default Android icon
├── base-icon-ios.png      # Default iOS icon
├── dev/
│   ├── android/
│   │   ├── icon-192.png
│   │   ├── icon-512.png
│   │   ├── icon-1024.png
│   │   └── adaptive-icon-foreground.png
│   └── ios/
│       ├── icon-1024.png
│       ├── icon-167.png
│       └── icon-180.png
├── staging/
│   ├── android/
│   │   ├── icon-192.png
│   │   ├── icon-512.png
│   │   ├── icon-1024.png
│   │   └── adaptive-icon-foreground.png
│   └── ios/
│       ├── icon-1024.png
│       ├── icon-167.png
│       └── icon-180.png
└── prod/
    ├── android/
    │   ├── icon-192.png
    │   ├── icon-512.png
    │   ├── icon-1024.png
    │   └── adaptive-icon-foreground.png
    └── ios/
        ├── icon-1024.png
        ├── icon-167.png
        └── icon-180.png
```

## How to Replace Icons

### Method 1: Manual Replacement (Recommended)

1. **Create your custom icons** for each flavor:
   - Design completely different icons for dev, staging, and prod
   - Ensure they follow platform guidelines (Android Material Design, iOS Human Interface Guidelines)

2. **Replace the generated icons**:
   ```bash
   # Replace dev icons
   cp your-dev-icon-192.png assets/icons/dev/android/icon-192.png
   cp your-dev-icon-512.png assets/icons/dev/android/icon-512.png
   cp your-dev-icon-1024.png assets/icons/dev/android/icon-1024.png
   cp your-dev-icon-108.png assets/icons/dev/android/adaptive-icon-foreground.png
   
   # Replace staging icons
   cp your-staging-icon-192.png assets/icons/staging/android/icon-192.png
   cp your-staging-icon-512.png assets/icons/staging/android/icon-512.png
   cp your-staging-icon-1024.png assets/icons/staging/android/icon-1024.png
   cp your-staging-icon-108.png assets/icons/staging/android/adaptive-icon-foreground.png
   
   # Replace prod icons
   cp your-prod-icon-192.png assets/icons/prod/android/icon-192.png
   cp your-prod-icon-512.png assets/icons/prod/android/icon-512.png
   cp your-prod-icon-1024.png assets/icons/prod/android/icon-1024.png
   cp your-prod-icon-108.png assets/icons/prod/android/adaptive-icon-foreground.png
   ```

3. **Do the same for iOS icons**:
   ```bash
   # Replace iOS icons for each flavor
   cp your-dev-icon-1024.png assets/icons/dev/ios/icon-1024.png
   cp your-dev-icon-167.png assets/icons/dev/ios/icon-167.png
   cp your-dev-icon-180.png assets/icons/dev/ios/icon-180.png
   # ... repeat for staging and prod
   ```

4. **Run the setup scripts**:
   ```bash
   ./scripts/setup-android-icons.sh
   ./scripts/setup-ios-icons.sh
   ```

### Method 2: Custom Icon Generation Script

Create a custom script that uses your specific icons instead of color-tinted versions:

```bash
#!/bin/bash
# custom-icon-setup.sh

# Copy your custom icons to the appropriate directories
copy_custom_icons() {
    local flavor=$1
    local custom_icon_dir="assets/custom-icons/${flavor}"
    
    if [ -d "$custom_icon_dir" ]; then
        # Copy Android icons
        cp "$custom_icon_dir/android/"*.png "assets/icons/${flavor}/android/"
        
        # Copy iOS icons  
        cp "$custom_icon_dir/ios/"*.png "assets/icons/${flavor}/ios/"
        
        echo "✅ Copied custom icons for ${flavor}"
    else
        echo "⚠️  Custom icon directory not found: $custom_icon_dir"
    fi
}

# Setup custom icons for all flavors
copy_custom_icons "dev"
copy_custom_icons "staging" 
copy_custom_icons "prod"

# Run the standard setup scripts
./scripts/setup-android-icons.sh
./scripts/setup-ios-icons.sh
```

## Icon Requirements

### Android Icons
- **icon-192.png**: 192x192px (for mdpi, hdpi, xhdpi)
- **icon-512.png**: 512x512px (for xxhdpi, xxxhdpi)
- **icon-1024.png**: 1024x1024px (for App Store)
- **adaptive-icon-foreground.png**: 108x108px (for adaptive icons)

### iOS Icons
- **icon-1024.png**: 1024x1024px (App Store)
- **icon-167.png**: 167x167px (iPad Pro)
- **icon-180.png**: 180x180px (iPhone)

## Testing Your Icons

1. **Build and test each flavor**:
   ```bash
   # Build dev flavor
   flutter build apk --flavor dev --debug
   
   # Build staging flavor
   flutter build apk --flavor staging --debug
   
   # Build prod flavor
   flutter build apk --flavor prod --debug
   ```

2. **Install and verify**:
   ```bash
   # Install dev app
   flutter install --flavor dev
   
   # Install prod app (on different device or after uninstalling dev)
   flutter install --flavor prod
   ```

3. **Check the icons** on your device's home screen and app drawer.

## Troubleshooting

### Icons Still Look the Same
- Ensure you've replaced ALL icon files in the flavor directories
- Run `flutter clean` before building
- Verify the setup scripts copied the new icons to the correct Android/iOS directories

### Icons Not Appearing
- Check that the AndroidManifest.xml references the correct icon resources
- Verify the build.gradle.kts has the correct flavor configurations
- Ensure the icon files are valid PNG images

### Build Errors
- Make sure all required icon sizes are present
- Check that icon files are not corrupted
- Verify file permissions are correct

## Best Practices

1. **Design Consistency**: While icons should be different, maintain some visual consistency (same style, similar elements)

2. **Clear Distinction**: Make sure the icons are easily distinguishable at a glance

3. **Environment Indicators**: Consider adding visual cues like:
   - "DEV" text overlay
   - Different color schemes
   - Environment-specific symbols

4. **Version Control**: Keep your custom icons in version control alongside the generated ones

5. **Documentation**: Document your icon choices and update this guide when you make changes

## Example Icon Concepts

### Development
- Base icon with "DEV" text overlay
- Green accent color
- Debug symbol (bug icon, wrench, etc.)

### Staging  
- Base icon with "STAGING" text overlay
- Orange accent color
- Test symbol (flask, test tube, etc.)

### Production
- Clean, polished version of your main icon
- Brand colors
- No environment indicators

## Scripts Reference

- `./scripts/generate-flavor-icons.sh` - Generates color-tinted icons (current approach)
- `./scripts/setup-android-icons.sh` - Copies icons to Android flavor directories
- `./scripts/setup-ios-icons.sh` - Copies icons to iOS flavor directories
- `./scripts/setup-all-icons.sh` - Runs all icon setup scripts

## Next Steps

1. Design your custom icons for each flavor
2. Replace the generated icons with your custom ones
3. Run the setup scripts
4. Build and test each flavor
5. Update this documentation with your specific icon choices
