# Custom Icons Directory

This directory is where you should place your custom icons for each flavor.

## Directory Structure

```
assets/custom-icons/
├── dev/
│   ├── android/
│   │   ├── icon-192.png          # 192x192px
│   │   ├── icon-512.png          # 512x512px
│   │   ├── icon-1024.png         # 1024x1024px
│   │   └── adaptive-icon-foreground.png  # 108x108px
│   └── ios/
│       ├── icon-1024.png         # 1024x1024px
│       ├── icon-167.png          # 167x167px
│       └── icon-180.png          # 180x180px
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

## How to Use

1. **Design your custom icons** for each flavor
2. **Place them in the appropriate directories** above
3. **Run the setup script**:
   ```bash
   ./scripts/setup-custom-icons.sh all assets/custom-icons
   ```
4. **Run the platform setup scripts**:
   ```bash
   ./scripts/setup-android-icons.sh
   ./scripts/setup-ios-icons.sh
   ```
5. **Build and test** your app with different flavors

## Icon Design Tips

### Development Icons
- Add "DEV" text overlay
- Use green accent colors
- Include debug symbols (bug, wrench, etc.)
- Make it clearly distinguishable as a development build

### Staging Icons
- Add "STAGING" or "TEST" text overlay
- Use orange/yellow accent colors
- Include test symbols (flask, test tube, etc.)
- Indicate it's a testing environment

### Production Icons
- Clean, polished design
- Use your brand colors
- No environment indicators
- Professional appearance

## File Requirements

- **Format**: PNG only
- **Transparency**: Supported
- **Quality**: High resolution, crisp edges
- **Dimensions**: Exact sizes as specified above
- **Naming**: Use exact filenames as shown

## Example Workflow

1. Create your custom icons in a design tool (Figma, Sketch, etc.)
2. Export them in the required sizes
3. Place them in the appropriate directories
4. Run the setup scripts
5. Build and test each flavor
6. Verify the icons appear correctly on your device
