#!/bin/bash

# Development Build Script
# Quick script to build development version

set -e

echo "🔧 Building Development Version"
echo "==============================="

# Default to Android if no platform specified
PLATFORM=${1:-android}
BUILD_TYPE=${2:-debug}

echo "Platform: $PLATFORM"
echo "Build Type: $BUILD_TYPE"
echo ""

# Run the universal build script
./scripts/build.sh dev "$PLATFORM" "$BUILD_TYPE"
