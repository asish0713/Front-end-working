#!/bin/bash

# iOS Project Cleanup Script for No Keyboard Version
# This script removes all SonaKeyboard references from the Xcode project

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_info() { echo -e "${BLUE}ℹ️  $1${NC}"; }
print_success() { echo -e "${GREEN}✅ $1${NC}"; }
print_warning() { echo -e "${YELLOW}⚠️  $1${NC}"; }

PROJECT_FILE="ios/Runner.xcodeproj/project.pbxproj"

if [ ! -f "$PROJECT_FILE" ]; then
    print_warning "iOS project file not found: $PROJECT_FILE"
    exit 1
fi

print_info "Cleaning iOS project configuration..."

# Backup original project file
cp "$PROJECT_FILE" "${PROJECT_FILE}.backup"
print_info "Created backup: ${PROJECT_FILE}.backup"

# Create cleaned version
cat > ios_cleanup_temp.py << 'EOF'
import sys
import re

def clean_xcode_project(file_path):
    with open(file_path, 'r') as f:
        content = f.read()
    
    # Remove SonaKeyboard related lines
    lines = content.split('\n')
    cleaned_lines = []
    
    skip_section = False
    brace_count = 0
    
    for line in lines:
        # Skip lines containing SonaKeyboard references
        if 'SonaKeyboard' in line or 'Pods_SonaKeyboard' in line:
            # If this line starts a section (contains {), we need to skip the entire section
            if '{' in line and '};' not in line:
                skip_section = True
                brace_count = line.count('{') - line.count('}')
                continue
            else:
                continue
        
        # Handle section skipping
        if skip_section:
            brace_count += line.count('{') - line.count('}')
            if brace_count <= 0:
                skip_section = False
            continue
        
        # Remove specific problematic lines
        if any(pattern in line for pattern in [
            'ECBEE200E80F45B5F627F6AE',  # SonaKeyboard framework reference
            'E9F8A0C5EC6FF35C6260E6FF',  # SonaKeyboard framework reference
            '23BA06',  # SonaKeyboard build file references
            'Embed Foundation Extensions',
            'PBXContainerItemProxy.*SonaKeyboard',
            'PBXCopyFilesBuildPhase.*Embed.*Extensions'
        ]):
            continue
            
        cleaned_lines.append(line)
    
    # Write cleaned content
    with open(file_path, 'w') as f:
        f.write('\n'.join(cleaned_lines))

if __name__ == "__main__":
    clean_xcode_project(sys.argv[1])
EOF

# Run the cleanup
python3 ios_cleanup_temp.py "$PROJECT_FILE"
rm ios_cleanup_temp.py

print_success "Removed SonaKeyboard references from Xcode project"

# Also clean up Podfile references
if [ -f "ios/Podfile" ]; then
    print_info "Cleaning Podfile..."
    sed -i.backup '/SonaKeyboard/d' ios/Podfile
    print_success "Cleaned Podfile"
fi

# Remove SonaKeyboard directory if it exists
if [ -d "ios/SonaKeyboard" ]; then
    print_info "Removing SonaKeyboard directory..."
    rm -rf ios/SonaKeyboard
    print_success "Removed SonaKeyboard directory"
fi

print_success "iOS project cleanup completed!"
print_info "Backup saved as: ${PROJECT_FILE}.backup"