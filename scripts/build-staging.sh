#!/bin/bash

# Staging Build Script
# Quick script to build staging version

set -e

echo "🧪 Building Staging Version"
echo "==========================="

# Default to Android if no platform specified
PLATFORM=${1:-android}
BUILD_TYPE=${2:-debug}

echo "Platform: $PLATFORM"
echo "Build Type: $BUILD_TYPE"
echo ""

# Run the universal build script
./scripts/build.sh staging "$PLATFORM" "$BUILD_TYPE"
