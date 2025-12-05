#!/bin/bash

# SwiftShopping Run Script
# Run the app in iOS Simulator from command line

PROJECT_NAME="SwiftShopping"
SCHEME="SwiftShopping"

echo "🚀 Starting iOS Simulator..."
echo ""

# Find any iPhone 16 Pro simulator (Pro, Pro Max, etc.)
SIMULATOR_LINE=$(xcrun simctl list devices | grep -i "iPhone 16 Pro" | head -1)

if [ -z "$SIMULATOR_LINE" ]; then
    echo "❌ No iPhone 16 Pro simulator found!"
    echo ""
    echo "Available simulators:"
    xcrun simctl list devices | grep "iPhone"
    exit 1
fi

# Extract simulator name (everything before the first parenthesis)
SIMULATOR_NAME=$(echo "$SIMULATOR_LINE" | sed -E 's/^[[:space:]]+([^(]+).*/\1/' | xargs)

# Extract UUID (format: XXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX)
SIMULATOR_ID=$(echo "$SIMULATOR_LINE" | grep -oE '[A-F0-9]{8}-[A-F0-9]{4}-[A-F0-9]{4}-[A-F0-9]{4}-[A-F0-9]{12}' | head -1)

if [ -z "$SIMULATOR_ID" ]; then
    echo "❌ Could not extract simulator ID!"
    echo "Line: $SIMULATOR_LINE"
    exit 1
fi

# Check if already booted
IS_BOOTED=$(echo "$SIMULATOR_LINE" | grep -c "Booted")

echo "📱 Using simulator: $SIMULATOR_NAME"
echo "   ID: $SIMULATOR_ID"
echo ""

if [ "$IS_BOOTED" -eq 0 ]; then
    echo "🔌 Booting simulator..."
    xcrun simctl boot "$SIMULATOR_ID" 2>/dev/null
    
    # Open Simulator app
    open -a Simulator
    
    # Wait for simulator to fully boot
    echo "⏳ Waiting for simulator to boot..."
    for i in {1..10}; do
        sleep 1
        BOOTED_CHECK=$(xcrun simctl list devices | grep "$SIMULATOR_ID" | grep -c "Booted")
        if [ "$BOOTED_CHECK" -gt 0 ]; then
            echo "✅ Simulator is booted!"
            break
        fi
        echo -n "."
    done
    echo ""
else
    echo "✅ Simulator is already running"
    echo ""
fi

echo "🏗️  Building and installing app..."

# Build using device name (more reliable than ID)
xcodebuild \
  -project "$PROJECT_NAME.xcodeproj" \
  -scheme "$SCHEME" \
  -configuration Debug \
  -sdk iphonesimulator \
  -destination "platform=iOS Simulator,name=$SIMULATOR_NAME" \
  -derivedDataPath ./build \
  build

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Build successful!"
    echo ""
    
    # Verify simulator is still booted
    BOOTED_CHECK=$(xcrun simctl list devices | grep "$SIMULATOR_ID" | grep -c "Booted")
    if [ "$BOOTED_CHECK" -eq 0 ]; then
        echo "⚠️  Simulator shutdown during build. Re-booting..."
        xcrun simctl boot "$SIMULATOR_ID" 2>/dev/null
        sleep 3
        open -a Simulator
    fi
    
    echo "📱 Installing app..."
    
    # Get bundle identifier
    BUNDLE_ID=$(xcodebuild -project "$PROJECT_NAME.xcodeproj" -showBuildSettings -scheme "$SCHEME" -configuration Debug 2>/dev/null | grep "PRODUCT_BUNDLE_IDENTIFIER" | head -1 | sed 's/.*= *//' | tr -d ' ')
    
    APP_PATH="./build/Build/Products/Debug-iphonesimulator/SwiftShopping.app"
    
    if [ -d "$APP_PATH" ]; then
        # Install app using UUID
        INSTALL_OUTPUT=$(xcrun simctl install "$SIMULATOR_ID" "$APP_PATH" 2>&1)
        if [ $? -eq 0 ]; then
            echo "✅ App installed!"
        else
            echo "⚠️  Install warning: $INSTALL_OUTPUT"
        fi
        
        echo ""
        echo "🚀 Launching app..."
        
        # Launch app using UUID
        LAUNCH_OUTPUT=$(xcrun simctl launch "$SIMULATOR_ID" "$BUNDLE_ID" 2>&1)
        if [ $? -eq 0 ]; then
            echo "✅ App launched!"
        else
            echo "⚠️  Launch output: $LAUNCH_OUTPUT"
            echo ""
            echo "💡 Try opening the simulator manually and launching the app:"
            echo "   open -a Simulator"
        fi
    else
        echo "❌ App bundle not found at: $APP_PATH"
        exit 1
    fi
else
    echo ""
    echo "❌ Build failed!"
    exit 1
fi
