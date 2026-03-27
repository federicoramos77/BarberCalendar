import SwiftUI

enum AppSpacing {
    static let screenHorizontalPadding: CGFloat = 16
    static let dayStripItemWidth: CGFloat = 50
    static let dayStripSpacing: CGFloat = 2

    static let hourRowHeight: CGFloat = 100
    static let timeGridLeadingWidth: CGFloat = 52
    static let cardCornerRadius: CGFloat = 12
    static let cardPadding: CGFloat = 10

    static let gridStartHour: Int = 7
    static let gridEndHour: Int = 21

    static var totalGridHours: Int { gridEndHour - gridStartHour }
    static var totalGridHeight: CGFloat {
        CGFloat(totalGridHours) * hourRowHeight
    }
}
