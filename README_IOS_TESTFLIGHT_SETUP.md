# iOS TestFlight Publishing Setup Guide

This guide provides a complete roadmap for setting up iOS TestFlight publishing with flavor support for the Sona Mobile app.

## 📋 Overview

The Sona Mobile app supports three flavors:
- **Development** (`com.sona.dev`) - For internal development and testing
- **Staging** (`com.sona.dev`) - For staging environment testing  
- **Production** (`ai.hellosona.app`) - For App Store and TestFlight distribution

## 🔍 Current Status

### ✅ **Already Configured:**
- Flutter flavor support with separate main files
- Firebase configurations for each flavor
- Basic Xcode project structure
- Development team ID: `9MJUTH9RW3`
- Bundle identifiers configured

### ❌ **Missing for TestFlight:**
- Flavor-specific Xcode schemes
- Production certificates and provisioning profiles
- Flavor-specific build configurations
- TestFlight upload automation

## 🚀 Implementation Plan

### **Phase 1: Xcode Project Configuration**

#### 1.1 Create Flavor-Specific Schemes

Create separate Xcode schemes for each flavor:

```bash
# Required schemes
ios/Runner.xcodeproj/xcshareddata/xcschemes/
├── Runner-Dev.xcscheme      # Development flavor
├── Runner-Staging.xcscheme  # Staging flavor
└── Runner-Prod.xcscheme     # Production flavor
```

**Scheme Configuration:**
- **Runner-Dev**: Bundle ID `com.sona.dev`, Display Name "Sona Dev"
- **Runner-Staging**: Bundle ID `com.sona.dev`, Display Name "Sona Staging"
- **Runner-Prod**: Bundle ID `ai.hellosona.app`, Display Name "Sona"

#### 1.2 Add Flavor-Specific Build Configurations

Add new build configurations to the Xcode project:

```bash
# New build configurations needed
Debug-Dev, Release-Dev, Profile-Dev
Debug-Staging, Release-Staging, Profile-Staging  
Debug-Prod, Release-Prod, Profile-Prod
```

#### 1.3 Configure Build Settings

For each flavor, configure:
- `PRODUCT_BUNDLE_IDENTIFIER`
- `INFOPLIST_KEY_CFBundleDisplayName`
- `DEVELOPMENT_TEAM`
- `CODE_SIGN_STYLE`
- `PROVISIONING_PROFILE_SPECIFIER`

### **Phase 2: Apple Developer Account Setup**

#### 2.1 Create App IDs

In Apple Developer Console, create the following App IDs:

```bash
# Required App IDs
1. com.sona.dev
   - Description: Sona Development/Staging
   - Capabilities: Push Notifications, App Groups, etc.

2. ai.hellosona.app  
   - Description: Sona Production
   - Capabilities: Push Notifications, App Groups, etc.
```

#### 2.2 Generate Certificates

Create the following certificates:

```bash
# Required certificates
1. iOS Distribution Certificate
   - Type: Apple Distribution
   - Purpose: App Store and TestFlight distribution
   - Validity: 1 year

2. iOS Development Certificate  
   - Type: Apple Development
   - Purpose: Development and testing
   - Validity: 1 year
```

#### 2.3 Create Provisioning Profiles

Generate provisioning profiles for each App ID:

```bash
# Required provisioning profiles
1. App Store Distribution Profile
   - App ID: ai.hellosona.app
   - Type: App Store
   - Purpose: TestFlight and App Store distribution

2. Ad Hoc Distribution Profile
   - App ID: com.sona.dev
   - Type: Ad Hoc
   - Purpose: Internal testing

3. Development Profile
   - App ID: com.sona.dev
   - Type: Development
   - Purpose: Development and debugging
```

### **Phase 3: Build Script Enhancement**

#### 3.1 Update iOS Build Function

Modify `scripts/build.sh` to support flavor-specific iOS builds:

```bash
# Enhanced build_ios() function should:
- Use correct Xcode scheme for each flavor
- Set proper build configuration
- Handle archive creation for TestFlight
- Support both development and distribution builds
```

#### 3.2 Create TestFlight Upload Script

Create `scripts/upload-testflight.sh`:

```bash
#!/bin/bash
# TestFlight Upload Script
# Usage: ./scripts/upload-testflight.sh <flavor> [build_type]

# Features:
- Build and archive the app for specified flavor
- Upload to TestFlight via Xcode or altool
- Handle different flavors (dev, staging, prod)
- Support both manual and automated uploads
```

### **Phase 4: App Store Connect Configuration**

#### 4.1 Create App Records

In App Store Connect, create app records:

```bash
# Required app records
1. Sona (Production)
   - Bundle ID: ai.hellosona.app
   - App Store listing and metadata

2. Sona Dev (Development) - Optional
   - Bundle ID: com.sona.dev
   - For internal testing only
```

#### 4.2 Configure TestFlight

Set up TestFlight for each app:

```bash
# TestFlight configuration
1. Create beta testing groups
2. Configure internal testing (up to 100 users)
3. Set up external testing (up to 10,000 users)
4. Configure beta app review process
```

## 🛠️ Implementation Steps

### **Step 1: Xcode Project Setup (Immediate)**

1. **Open Xcode project:**
   ```bash
   open ios/Runner.xcworkspace
   ```

2. **Create flavor-specific schemes:**
   - Duplicate existing `Runner` scheme
   - Rename to `Runner-Dev`, `Runner-Staging`, `Runner-Prod`
   - Configure each scheme with appropriate settings

3. **Add build configurations:**
   - Project Settings → Info → Configurations
   - Duplicate existing configurations for each flavor
   - Set appropriate build settings

4. **Configure bundle identifiers:**
   - Update `PRODUCT_BUNDLE_IDENTIFIER` for each configuration
   - Set `INFOPLIST_KEY_CFBundleDisplayName` for each flavor

### **Step 2: Apple Developer Account (Later)**

1. **Access Apple Developer Console:**
   - Go to [developer.apple.com](https://developer.apple.com)
   - Navigate to Certificates, Identifiers & Profiles

2. **Create App IDs:**
   - Identifiers → App IDs → Register New App ID
   - Configure capabilities for each App ID

3. **Generate certificates:**
   - Certificates → Create New Certificate
   - Download and install certificates in Keychain

4. **Create provisioning profiles:**
   - Profiles → Create New Profile
   - Link to App ID and certificates
   - Download and install profiles

### **Step 3: Build Script Updates (Immediate)**

1. **Update `build_ios()` function:**
   ```bash
   # Modify scripts/build.sh
   - Add scheme selection based on flavor
   - Configure archive creation
   - Handle different build types
   ```

2. **Create TestFlight upload script:**
   ```bash
   # Create scripts/upload-testflight.sh
   - Build and archive functionality
   - Upload to TestFlight
   - Error handling and logging
   ```

### **Step 4: App Store Connect (Later)**

1. **Create app records:**
   - App Store Connect → My Apps → New App
   - Configure app information and metadata

2. **Set up TestFlight:**
   - Configure beta testing groups
   - Set up internal and external testing
   - Configure beta app review

## 📝 Build Commands

### **Development Builds:**
```bash
# Build development version
./scripts/build.sh dev ios debug

# Build and upload to TestFlight (when ready)
./scripts/upload-testflight.sh dev
```

### **Staging Builds:**
```bash
# Build staging version  
./scripts/build.sh staging ios release

# Build and upload to TestFlight (when ready)
./scripts/upload-testflight.sh staging
```

### **Production Builds:**
```bash
# Build production version
./scripts/build.sh prod ios release

# Build and upload to TestFlight (when ready)
./scripts/upload-testflight.sh prod
```

## 🔧 Configuration Files

### **Required Files:**
```bash
# Xcode project files
ios/Runner.xcodeproj/project.pbxproj
ios/Runner.xcodeproj/xcshareddata/xcschemes/
├── Runner-Dev.xcscheme
├── Runner-Staging.xcscheme
└── Runner-Prod.xcscheme

# Build scripts
scripts/build.sh
scripts/upload-testflight.sh

# Firebase configurations (already exist)
ios/Runner/Configurations/
├── GoogleService-Info-Dev.plist
├── GoogleService-Info-Staging.plist
└── GoogleService-Info-Prod.plist
```

### **Apple Developer Files:**
```bash
# Certificates (to be created)
Certificates/
├── iOS_Distribution_Certificate.p12
└── iOS_Development_Certificate.p12

# Provisioning Profiles (to be created)
Profiles/
├── App_Store_Distribution_Profile.mobileprovision
├── Ad_Hoc_Distribution_Profile.mobileprovision
└── Development_Profile.mobileprovision
```

## 🚨 Important Notes

### **Security:**
- Never commit certificates or provisioning profiles to version control
- Use environment variables for sensitive information
- Store certificates securely (Keychain, CI/CD secrets)

### **Bundle ID Management:**
- Development and Staging use the same bundle ID (`com.sona.dev`)
- Production uses a different bundle ID (`ai.hellosona.app`)
- This allows installing all three versions simultaneously

### **TestFlight Limitations:**
- Internal testing: Up to 100 users
- External testing: Up to 10,000 users
- Beta app review required for external testing
- 90-day expiration for external testing builds

## 🆘 Troubleshooting

### **Common Issues:**

1. **Code signing errors:**
   ```bash
   # Check certificates and provisioning profiles
   - Verify certificates are installed in Keychain
   - Ensure provisioning profiles are valid
   - Check bundle ID matches App ID
   ```

2. **Build configuration errors:**
   ```bash
   # Verify Xcode project settings
   - Check build configurations exist
   - Verify scheme settings
   - Ensure correct bundle identifiers
   ```

3. **TestFlight upload failures:**
   ```bash
   # Check upload requirements
   - Verify app is properly signed
   - Check App Store Connect app record exists
   - Ensure all required metadata is provided
   ```

### **Useful Commands:**
```bash
# Check installed certificates
security find-identity -v -p codesigning

# List provisioning profiles
ls ~/Library/MobileDevice/Provisioning\ Profiles/

# Clean Xcode build folder
rm -rf ~/Library/Developer/Xcode/DerivedData/

# Check bundle identifier
grep PRODUCT_BUNDLE_IDENTIFIER ios/Runner.xcodeproj/project.pbxproj
```

## 📚 Additional Resources

- [Apple Developer Documentation](https://developer.apple.com/documentation/)
- [TestFlight Documentation](https://developer.apple.com/testflight/)
- [App Store Connect Help](https://help.apple.com/app-store-connect/)
- [Flutter iOS Deployment Guide](https://docs.flutter.dev/deployment/ios)

## 🎯 Success Criteria

### **Phase 1 Complete When:**
- [ ] Flavor-specific Xcode schemes created
- [ ] Build configurations added
- [ ] Build script updated
- [ ] TestFlight upload script created

### **Phase 2 Complete When:**
- [ ] App IDs created in Apple Developer Console
- [ ] Certificates generated and installed
- [ ] Provisioning profiles created and installed
- [ ] Xcode project configured with certificates

### **Phase 3 Complete When:**
- [ ] App records created in App Store Connect
- [ ] TestFlight groups configured
- [ ] First build successfully uploaded to TestFlight
- [ ] Beta testing process established

---

**Note:** This guide should be followed in phases. Phase 1 (Xcode configuration) can be implemented immediately, while Phases 2-3 require Apple Developer Account setup and should be done when ready for production deployment.
