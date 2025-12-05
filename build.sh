#!/bin/bash

# SwiftShopping Build Script
# Build and run the app entirely from command line

PROJECT_NAME="SwiftShopping"
SCHEME="SwiftShopping"

echo "🏗️  Building $PROJECT_NAME..."
echo ""

# Build without specifying destination - xcodebuild will use default
# This is more reliable when SDK versions might vary
xcodebuild \
  -project "$PROJECT_NAME.xcodeproj" \
  -scheme "$SCHEME" \
  -configuration Debug \
  -sdk iphonesimulator \
  -derivedDataPath ./build \
  build

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Build successful!"
    echo ""
    echo "📱 To run the app:"
    echo "   ./run.sh"
    echo ""
    echo "Or open in Xcode:"
    echo "   open $PROJECT_NAME.xcodeproj"
else
    echo ""
    echo "❌ Build failed!"
    echo ""
    echo "💡 Try opening the project in Xcode to resolve SDK issues:"
    echo "   open $PROJECT_NAME.xcodeproj"
    echo ""
    echo "Then build from Xcode (Cmd+B) to ensure everything is set up correctly."
    exit 1
fi
