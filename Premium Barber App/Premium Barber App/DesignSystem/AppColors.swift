import SwiftUI

// Colors extracted from Figma design spec (Resources/Colors & Overlays.png)
// Palette rows: black/solid, black/muted, grey/solid, grey/muted, primary, red, yellow
enum AppColors {
    // Backgrounds — black/solid palette
    static let screenBackground = Color(hex: 0x121212)   // black/solid 700
    static let cardBackground = Color(hex: 0x1C1C1C)     // black/solid 500
    static let elevatedSurface = Color(hex: 0x262626)     // black/solid 400

    // Day strip
    static let todayHighlight = Color(hex: 0x262626)      // black/solid 400

    // Current time — primary palette
    static let currentTimeGreen = Color(hex: 0x83BB97)    // primary 100

    // Payment badges — red palette
    static let paymentFailedBg = Color(hex: 0x461A1B).opacity(0.4)  // red 700 at 40%
    static let paymentFailedText = Color(hex: 0xC5565A)   // red 300
    static let noCardBg = Color(hex: 0x493F2E).opacity(0.4)  // yellow 700 at 40%
    static let noCardText = Color(hex: 0xC4A56A)          // yellow 400

    // Text — black/solid + black/muted palettes
    static let primaryText = Color.white
    static let secondaryText = Color(hex: 0x888888)       // black/muted 900
    static let tertiaryText = Color(hex: 0x575757)        // black/solid 50

    // Grid
    static let gridLine = Color.white.opacity(0.06)

    // Buttons — yellow palette
    static let buttonBackground = Color(hex: 0xF8ECDB)    // yellow 50
    static let buttonText = Color(hex: 0x121212)           // black/solid 700

    // Tab bar
    static let tabBarBackground = Color(hex: 0x161616)    // black/solid 600
    static let tabBarActive = Color.white
    static let tabBarInactive = Color(hex: 0x575757)      // black/solid 50

    // Skeleton
    static let skeletonBase = Color(hex: 0x1C1C1C)        // black/solid 500
    static let skeletonHighlight = Color(hex: 0x262626)    // black/solid 400
}

extension Color {
    init(hex: UInt, opacity: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}
