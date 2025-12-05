# SwiftShopping - E-Commerce iOS App

A complete, modern e-commerce shopping app built with SwiftUI, featuring product browsing, shopping cart, checkout, user accounts, favorites, reviews, and full iOS integration.

## 🎯 Features

### Core Shopping Features
- ✅ Product browsing with category filters
- ✅ Advanced search with real-time results
- ✅ Product detail pages with image galleries
- ✅ Shopping cart with quantity management
- ✅ Complete checkout flow
- ✅ Order history and tracking
- ✅ Product reviews and ratings
- ✅ Personalized recommendations
- ✅ Favorites and wishlist

### iOS Native Features
- ✅ Face ID / Touch ID authentication
- ✅ Apple Pay integration
- ✅ Camera / QR code scanning
- ✅ Push notifications for order updates
- ✅ Dark mode support
- ✅ Accessibility support

## 📁 Project Structure

```
SwiftShopping/
├── SwiftShopping.xcodeproj/   # Xcode project (generated)
├── project.yml                 # XcodeGen configuration
├── build.sh                    # Build script
├── run.sh                      # Run script
└── SwiftShopping/              # Source code
    ├── App/                    # App entry point
    ├── Models/                 # Data models
    ├── ViewModels/             # Business logic
    ├── Views/                  # UI components
    │   ├── Home/              # Home/browse screens
    │   ├── Product/           # Product detail screens
    │   ├── Cart/              # Shopping cart
    │   ├── Search/            # Search and filters
    │   ├── Profile/           # User profile
    │   └── Auth/              # Authentication
    ├── Services/               # Business services
    ├── Utilities/              # Helpers and extensions
    ├── Resources/              # Data files
    │   └── Data/              # JSON mock data
    ├── Tests/                  # Unit tests
    └── Info.plist              # App configuration
```

## 🚀 Getting Started

### Prerequisites
- macOS 12.0 or later
- Xcode Command Line Tools (`xcode-select --install`)
- xcodegen (installed via Homebrew)

### Quick Start

**First Time Setup (Required):**
```bash
cd "/Users/petermvita/Desktop/Coding Projects/SwiftShopping"
open SwiftShopping.xcodeproj
```

Then in Xcode:
1. Build once (Cmd+B) to resolve SDK dependencies
2. Select a simulator (iPhone 16 Pro or any available)
3. Close Xcode

**After first setup, build from command line:**
```bash
./build.sh
```

**Build and run in simulator:**
```bash
./run.sh
```

**Note:** If build scripts fail, open in Xcode first to ensure SDK dependencies are resolved.

### Development Workflow

1. **Edit code** in Cursor (any `.swift` file)
2. **Build** using `./build.sh` or `xcodebuild` commands
3. **Run** using `./run.sh` or simulator commands
4. Everything works from command line!

See `CURSOR_SETUP.md` for detailed command-line instructions.

## 📱 Usage

### For Users
1. **Browse Products**: Navigate the home screen to see all products
2. **Search**: Use the search tab to find specific products
3. **View Details**: Tap any product to see full details
4. **Add to Cart**: Select size/color and add to cart
5. **Checkout**: Review cart and proceed to checkout
6. **Pay**: Use Apple Pay or other payment methods
7. **Track Orders**: View order history in profile

### For Developers
- **Architecture**: MVVM pattern with SwiftUI
- **Services**: Singleton-based for easy access
- **Data**: Mock data loaded from JSON files
- **Persistence**: UserDefaults for local storage
- **Reactive**: Combine framework for state management

## 🧪 Testing

Unit tests are included in the `Tests/` directory:
- `ProductViewModelTests.swift`
- `CartViewModelTests.swift`
- `DataServiceTests.swift`
- `StorageServiceTests.swift`

To run tests in Xcode: Cmd+U

## 🔧 Configuration

### Info.plist Permissions
All required permissions are configured:
- `NSCameraUsageDescription` - QR code scanning
- `NSPhotoLibraryUsageDescription` - Profile photos
- `NSFaceIDUsageDescription` - Biometric authentication
- `NSUserNotificationsUsageDescription` - Order notifications

### Capabilities
- Apple Pay (requires merchant ID for production)
- Push Notifications
- Camera access
- Face ID/Touch ID

### Apple Pay Setup
- Requires merchant ID for production use
- Test merchant ID works for development
- Only works on real devices (not simulators)

## 📝 Important Notes

- **Apple Pay**: Requires real device + merchant setup (won't work in simulator)
- **Face ID/Touch ID**: Only works on real devices
- **Camera/QR**: Requires real device
- **Notifications**: Local notifications work in simulator
- **Mock Data**: All product data is in JSON files (`Resources/Data/`)

## 🎨 Design

- Modern iOS design (iOS 16+ style)
- Responsive layouts for all iPhone sizes
- Dark mode support
- Smooth animations and transitions
- Clear visual hierarchy

## 📋 Project Status

**Status: ✅ 100% Complete**

- ✅ All 49+ Swift source files implemented
- ✅ All UI components complete
- ✅ All services functional
- ✅ All view models complete
- ✅ Xcode project generated
- ✅ Test suite created
- ✅ Documentation complete

## 📄 License

This project is for demonstration purposes.

---

**Ready to build!** Everything is set up and ready to go. Build and run using the scripts or open in Xcode.
