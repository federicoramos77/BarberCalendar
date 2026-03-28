import SwiftUI

extension Font {
    static func enkel(size: CGFloat, weight: Weight = .regular) -> Font {
        let name: String
        switch weight {
        case .ultraLight, .thin:
            name = "EnkelVariable-ExtraLight"
        case .light:
            name = "EnkelVariable-Light"
        case .regular:
            name = "EnkelVariable-Regular"
        case .medium:
            name = "EnkelVariable-Medium"
        case .semibold:
            name = "EnkelVariable-SemiBold"
        case .bold:
            name = "EnkelVariable-Bold"
        case .heavy, .black:
            name = "EnkelVariable-Black"
        default:
            name = "EnkelVariable-Regular"
        }
        return .custom(name, size: size)
    }
}
