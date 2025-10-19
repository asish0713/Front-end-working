#!/bin/bash

# Production Build Script
# Quick script to build production version

set -e

echo "🚀 Building Production Version"
echo "============================="

# Default to Android if no platform specified
PLATFORM=${1:-android}
BUILD_TYPE=${2:-release}

echo "Platform: $PLATFORM"
echo "Build Type: $BUILD_TYPE"
echo ""

# Run the universal build script
./scripts/build.sh prod "$PLATFORM" "$BUILD_TYPE"
