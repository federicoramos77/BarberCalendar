import SwiftUI

// Colors extracted from Figma design spec (Resources/Colors & Overlays.png)
// Palette rows: black/solid, black/muted, grey/solid, grey/muted, primary, red, yellow
enum AppColors {
    // Backgrounds
    static let screenBackground = Color(hex: 0x121212)
    static let cardBackground = Color(hex: 0x1C1C1C)
    static let elevatedSurface = Color(hex: 0x262626)
    static let darkButtonFill = Color(hex: 0x232323)

    // Day strip
    static let todayHighlight = Color(hex: 0x2F2F2F)

    // Primary palette
    static let primary900 = Color(hex: 0x0A130E)
    static let currentTimeGreen = Color(hex: 0x83BB97)

    // Payment badges
    static let paymentFailedText = Color(hex: 0x793235)
    static let noCardText = Color(hex: 0x793235)

    // Text
    static let primaryText = Color(hex: 0xFDFDFD)
    static let calendarTitle = Color(hex: 0xF4F4F4)
    static let pickerTextList2 = Color(hex: 0xDDDDDD)
    static let pickerTimeFormat = Color(hex: 0x6A6A6A)
    static let listItemTitle = Color(hex: 0xFBFBFB)
    static let listItem2 = Color(hex: 0x9B9B9B)
    static let subheadline = Color(hex: 0x929292)
    static let listItem = Color(hex: 0xACACAC)
    static let cardText = Color(hex: 0x888888)
    static let secondaryText = Color(hex: 0x888888)
    static let listItemTime = Color(hex: 0x545454)
    static let pastDay = Color(hex: 0x4D4D4D)
    static let tertiaryText = Color(hex: 0x575757)


    // Grid
    static let gridLine = Color.white.opacity(0.06)

    // Buttons
    static let buttonBackground = Color(hex: 0xE0E0E0)
    static let buttonText = Color(hex: 0x121212)

    // Tab bar
    static let tabBarBackground = Color(hex: 0x1C1C1C).opacity(0.75)
    static let tabBar = Color(hex: 0xF4F4F4)

    // Skeleton
    static let skeletonBase = Color(hex: 0x1C1C1C)
    static let skeletonHighlight = Color(hex: 0x262626)
}
