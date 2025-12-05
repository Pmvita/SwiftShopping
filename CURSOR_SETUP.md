# Cursor Development Guide

Complete guide for developing SwiftShopping entirely in Cursor using command-line tools.

## 🚀 Quick Commands

### Build Project
```bash
./build.sh
```

### Build and Run in Simulator
```bash
./run.sh
```

## ⚠️ First Time Setup

If you get SDK/destination errors, open the project in Xcode first:
```bash
open SwiftShopping.xcodeproj
```

Then:
1. Build once in Xcode (Cmd+B) to let Xcode resolve SDK dependencies
2. Select a simulator in Xcode
3. Close Xcode and use the scripts from then on

## 📝 Detailed Commands

### Build Options

**Simple build (auto-detects destination):**
```bash
xcodebuild -project SwiftShopping.xcodeproj -scheme SwiftShopping -sdk iphonesimulator build
```

**Build for specific simulator:**
```bash
xcodebuild -project SwiftShopping.xcodeproj \
  -scheme SwiftShopping \
  -sdk iphonesimulator \
  -destination "platform=iOS Simulator,name=iPhone 16 Pro" \
  build
```

### Simulator Management

**List available simulators:**
```bash
xcrun simctl list devices available
```

**Boot a simulator:**
```bash
xcrun simctl boot "iPhone 16 Pro"
open -a Simulator
```

**List running simulators:**
```bash
xcrun simctl list devices | grep Booted
```

**Shutdown simulator:**
```bash
xcrun simctl shutdown "iPhone 16 Pro"
```

### Running the App

**Build and install:**
```bash
xcodebuild -project SwiftShopping.xcodeproj \
  -scheme SwiftShopping \
  -sdk iphonesimulator \
  -destination "platform=iOS Simulator,name=iPhone 16 Pro" \
  -derivedDataPath ./build \
  build
```

**Launch app on simulator:**
```bash
# Get bundle ID first
BUNDLE_ID=$(xcodebuild -project SwiftShopping.xcodeproj -showBuildSettings -scheme SwiftShopping | grep "PRODUCT_BUNDLE_IDENTIFIER" | head -1 | sed 's/.*= *//' | tr -d ' ')

# Launch
xcrun simctl launch "iPhone 16 Pro" "$BUNDLE_ID"
```

## 🔧 Regenerating Xcode Project

If you modify `project.yml`, regenerate the project:

```bash
xcodegen generate
```

## 📁 File Structure

```
SwiftShopping/
├── SwiftShopping.xcodeproj/   # Auto-generated (don't edit manually)
├── project.yml                 # Edit this to change project config
├── build.sh                    # Build script
├── run.sh                      # Run script
└── SwiftShopping/              # Your source code
```

## 🛠️ Development Workflow

1. **Edit code** in Cursor
2. **Save files**
3. **Build** with `./build.sh`
4. **Run** with `./run.sh`
5. **Test** in simulator

## 💡 Tips

- Use `./run.sh` for the easiest build + run experience
- Check build errors in terminal output
- Simulator logs appear in terminal when using `xcrun simctl launch`
- All source files are in `SwiftShopping/SwiftShopping/`
- If build fails, try opening in Xcode first to resolve SDK issues

## ⚠️ Limitations

These features require real devices:
- Apple Pay
- Face ID / Touch ID
- Camera / QR scanning

Everything else works perfectly in simulator!

## 🔧 Troubleshooting

**Build fails with SDK errors:**
1. Open project in Xcode: `open SwiftShopping.xcodeproj`
2. Build once in Xcode (Cmd+B)
3. Close Xcode and try scripts again

**Simulator not found:**
- List available: `xcrun simctl list devices available`
- Create new simulator in Xcode if needed

**App won't launch:**
- Make sure simulator is booted
- Check bundle ID is correct
- Verify app was built successfully
