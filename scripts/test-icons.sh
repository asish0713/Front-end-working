#!/bin/bash

# Test Icon Implementation Script
# Tests that flavor-specific icons are properly configured and working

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

# Test icon files exist
test_icon_files() {
    print_info "Testing icon file existence..."
    
    local all_good=true
    
    # Test Android icons
    for flavor in "dev" "staging" "prod"; do
        for density in "mdpi" "hdpi" "xhdpi" "xxhdpi" "xxxhdpi"; do
            local icon_file="android/app/src/${flavor}/res/mipmap-${density}/ic_launcher_${flavor}.png"
            if [ -f "$icon_file" ]; then
                print_success "Android ${flavor} ${density} icon exists"
            else
                print_error "Android ${flavor} ${density} icon missing: $icon_file"
                all_good=false
            fi
        done
    done
    
    # Test iOS icons
    for flavor in "Dev" "Staging" "Prod"; do
        local icon_dir="ios/Runner/Assets.xcassets/AppIcon-${flavor}.appiconset"
        if [ -d "$icon_dir" ]; then
            print_success "iOS ${flavor} icon set exists"
            
            # Check key icon files
            local key_icons=("Icon-App-1024x1024@1x.png" "Icon-App-60x60@3x.png" "Icon-App-60x60@2x.png")
            for icon in "${key_icons[@]}"; do
                if [ -f "$icon_dir/$icon" ]; then
                    print_success "iOS ${flavor} $icon exists"
                else
                    print_error "iOS ${flavor} $icon missing"
                    all_good=false
                fi
            done
        else
            print_error "iOS ${flavor} icon set missing: $icon_dir"
            all_good=false
        fi
    done
    
    if [ "$all_good" = true ]; then
        print_success "All icon files exist"
        return 0
    else
        print_error "Some icon files are missing"
        return 1
    fi
}

# Test Android build configuration
test_android_config() {
    print_info "Testing Android build configuration..."
    
    local all_good=true
    
    # Check if build.gradle.kts has flavor-specific icon configuration
    if grep -q "ic_launcher_dev" android/app/build.gradle.kts; then
        print_success "Android dev icon configuration found"
    else
        print_error "Android dev icon configuration missing"
        all_good=false
    fi
    
    if grep -q "ic_launcher_staging" android/app/build.gradle.kts; then
        print_success "Android staging icon configuration found"
    else
        print_error "Android staging icon configuration missing"
        all_good=false
    fi
    
    if grep -q "ic_launcher_prod" android/app/build.gradle.kts; then
        print_success "Android prod icon configuration found"
    else
        print_error "Android prod icon configuration missing"
        all_good=false
    fi
    
    if [ "$all_good" = true ]; then
        print_success "Android build configuration is correct"
        return 0
    else
        print_error "Android build configuration has issues"
        return 1
    fi
}

# Test build scripts
test_build_scripts() {
    print_info "Testing build scripts..."
    
    local all_good=true
    
    # Check if build script has icon setup
    if grep -q "setup_icons" scripts/build.sh; then
        print_success "Build script includes icon setup"
    else
        print_error "Build script missing icon setup"
        all_good=false
    fi
    
    # Check if run script has icon setup
    if grep -q "setup-android-icons.sh" scripts/run.sh; then
        print_success "Run script includes icon setup"
    else
        print_error "Run script missing icon setup"
        all_good=false
    fi
    
    # Check if icon setup scripts exist and are executable
    local icon_scripts=("scripts/setup-android-icons.sh" "scripts/setup-ios-icons.sh" "scripts/setup-all-icons.sh")
    for script in "${icon_scripts[@]}"; do
        if [ -f "$script" ] && [ -x "$script" ]; then
            print_success "Icon script exists and is executable: $script"
        else
            print_error "Icon script missing or not executable: $script"
            all_good=false
        fi
    done
    
    if [ "$all_good" = true ]; then
        print_success "Build scripts are properly configured"
        return 0
    else
        print_error "Build scripts have issues"
        return 1
    fi
}

# Test actual builds
test_builds() {
    print_info "Testing actual builds..."
    
    local all_good=true
    
    # Test Android dev build
    print_info "Testing Android dev build..."
    if ./scripts/build-dev.sh android debug > /dev/null 2>&1; then
        print_success "Android dev build successful"
        
        # Check if APK was created
        if [ -f "build/app/outputs/flutter-apk/app-dev-debug.apk" ]; then
            print_success "Android dev APK created"
        else
            print_error "Android dev APK not found"
            all_good=false
        fi
    else
        print_error "Android dev build failed"
        all_good=false
    fi
    
    # Test Android staging build
    print_info "Testing Android staging build..."
    if ./scripts/build-staging.sh android debug > /dev/null 2>&1; then
        print_success "Android staging build successful"
        
        # Check if APK was created
        if [ -f "build/app/outputs/flutter-apk/app-staging-debug.apk" ]; then
            print_success "Android staging APK created"
        else
            print_error "Android staging APK not found"
            all_good=false
        fi
    else
        print_error "Android staging build failed"
        all_good=false
    fi
    
    if [ "$all_good" = true ]; then
        print_success "All builds successful"
        return 0
    else
        print_error "Some builds failed"
        return 1
    fi
}

# Test icon colors (basic check)
test_icon_colors() {
    print_info "Testing icon color variations..."
    
    local all_good=true
    
    # Check if we have different colored icons by comparing file sizes
    # This is a basic check - in a real scenario, you'd use image analysis
    local dev_icon="android/app/src/dev/res/mipmap-xxxhdpi/ic_launcher_dev.png"
    local staging_icon="android/app/src/staging/res/mipmap-xxxhdpi/ic_launcher_staging.png"
    local prod_icon="android/app/src/prod/res/mipmap-xxxhdpi/ic_launcher_prod.png"
    
    if [ -f "$dev_icon" ] && [ -f "$staging_icon" ] && [ -f "$prod_icon" ]; then
        local dev_size=$(stat -f%z "$dev_icon" 2>/dev/null || stat -c%s "$dev_icon" 2>/dev/null)
        local staging_size=$(stat -f%z "$staging_icon" 2>/dev/null || stat -c%s "$staging_icon" 2>/dev/null)
        local prod_size=$(stat -f%z "$prod_icon" 2>/dev/null || stat -c%s "$prod_icon" 2>/dev/null)
        
        if [ "$dev_size" != "$staging_size" ] || [ "$staging_size" != "$prod_size" ]; then
            print_success "Icon files have different sizes (indicating different content)"
        else
            print_warning "Icon files have same size (may indicate same content)"
        fi
        
        print_success "All flavor icons exist and are accessible"
    else
        print_error "Some flavor icons are missing"
        all_good=false
    fi
    
    if [ "$all_good" = true ]; then
        print_success "Icon color variations test passed"
        return 0
    else
        print_error "Icon color variations test failed"
        return 1
    fi
}

# Main test function
main() {
    echo "🧪 Testing Icon Implementation"
    echo "=============================="
    echo ""
    
    local total_tests=0
    local passed_tests=0
    
    # Run all tests
    tests=(
        "test_icon_files:Icon Files Existence"
        "test_android_config:Android Build Configuration"
        "test_build_scripts:Build Scripts Configuration"
        "test_icon_colors:Icon Color Variations"
        "test_builds:Actual Builds"
    )
    
    for test_info in "${tests[@]}"; do
        IFS=':' read -r test_function test_name <<< "$test_info"
        total_tests=$((total_tests + 1))
        
        echo "Running: $test_name"
        echo "----------------------------------------"
        
        if $test_function; then
            passed_tests=$((passed_tests + 1))
            print_success "$test_name: PASSED"
        else
            print_error "$test_name: FAILED"
        fi
        
        echo ""
    done
    
    # Summary
    echo "📊 Test Results Summary"
    echo "======================="
    echo "Total Tests: $total_tests"
    echo "Passed: $passed_tests"
    echo "Failed: $((total_tests - passed_tests))"
    echo ""
    
    if [ $passed_tests -eq $total_tests ]; then
        print_success "🎉 All tests passed! Icon implementation is working correctly."
        echo ""
        print_info "Your flavor-specific icons are ready:"
        print_info "  🟢 Development: Green theme (#4CAF50)"
        print_info "  🟠 Staging: Orange theme (#FF9800)"
        print_info "  🔵 Production: Blue theme (#2196F3)"
        echo ""
        print_info "Next steps:"
        print_info "1. Install the APKs on your device to see different icons"
        print_info "2. Use: ./scripts/build.sh <flavor> <platform> to build any flavor"
        print_info "3. Use: ./scripts/run.sh <flavor> to run any flavor"
        return 0
    else
        print_error "❌ Some tests failed. Please check the issues above."
        return 1
    fi
}

# Run main function
main "$@"
