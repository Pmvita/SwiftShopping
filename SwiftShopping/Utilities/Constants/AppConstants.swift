import Foundation
import SwiftUI

struct AppConstants {
    struct Colors {
        static let primary = Color(red: 0.0, green: 0.48, blue: 1.0) // iOS Blue
        static let secondary = Color(red: 0.55, green: 0.55, blue: 0.57)
        static let background = Color(uiColor: .systemBackground)
        static let cardBackground = Color(uiColor: .secondarySystemBackground)
        static let accent = Color(red: 1.0, green: 0.58, blue: 0.0)
    }
    
    struct Spacing {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let extraLarge: CGFloat = 32
    }
    
    struct CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
    }
    
    struct Animation {
        static let quick = SwiftUI.Animation.easeInOut(duration: 0.2)
        static let standard = SwiftUI.Animation.easeInOut(duration: 0.3)
        static let slow = SwiftUI.Animation.easeInOut(duration: 0.5)
    }
}


