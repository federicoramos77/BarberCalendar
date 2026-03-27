import SwiftUI

// Colors extracted from Figma design spec (Resources/Colors & Overlays.png)
// Palette rows: black/solid, black/muted, grey/solid, grey/muted, primary, red, yellow
enum AppColors {
    // Backgrounds
    static let screenBackground = Color(hex: 0x121212)
    static let cardBackground = Color(hex: 0x1C1C1C)
    static let elevatedSurface = Color(hex: 0x262626)

    // Day strip
    static let todayHighlight = Color(hex: 0x262626)

    // Primary palette
    static let primary900 = Color(hex: 0x0A130E)
    static let currentTimeGreen = Color(hex: 0x83BB97)

    // Payment badges
    static let paymentFailedBg = Color(hex: 0x461A1B).opacity(0.4)
    static let paymentFailedText = Color(hex: 0xC5565A)
    static let noCardBg = Color(hex: 0x493F2E).opacity(0.4)
    static let noCardText = Color(hex: 0xC4A56A)

    // Text
    static let primaryText = Color.white
    static let pickerTextList2 = Color(hex: 0xDDDDDD)
    static let listItemTitle = Color(hex: 0xFBFBFB)
    static let listItem = Color(hex: 0xACACAC)
    static let cardText = Color(hex: 0x888888)
    static let secondaryText = Color(hex: 0x888888)
    static let listItemTime = Color(hex: 0x545454)
    static let pastDay = Color(hex: 0x4D4D4D)
    static let tertiaryText = Color(hex: 0x575757)

    // Grid
    static let gridLine = Color.white.opacity(0.06)

    // Buttons
    static let buttonBackground = Color(hex: 0xF8ECDB)
    static let buttonText = Color(hex: 0x121212)

    // Tab bar
    static let tabBarBackground = Color(hex: 0x1C1C1C).opacity(0.75)
    static let tabBar = Color(hex: 0xF4F4F4)

    // Skeleton
    static let skeletonBase = Color(hex: 0x1C1C1C)
    static let skeletonHighlight = Color(hex: 0x262626)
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
