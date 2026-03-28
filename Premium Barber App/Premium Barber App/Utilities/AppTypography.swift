import SwiftUI

// Typography styles from Figma design spec (Resources/Typography.png)
// Using system font as placeholder — swap to "Enkel" when font files are available.
// Names match the Figma style names: "styleName/weight"
enum AppTypography {

    // MARK: - Headings (H1–H5)

    static let h1Bold = Font.system(size: 34, weight: .bold)
    static let h1Semibold = Font.system(size: 34, weight: .semibold)
    static let h2Bold = Font.system(size: 28, weight: .bold)
    static let h3Black = Font.system(size: 22, weight: .black)
    static let h4Bold = Font.system(size: 18, weight: .bold)
    static let h5Bold = Font.system(size: 16, weight: .bold)

    // MARK: - Titles (Title 1–5)

    static let title1Bold = Font.system(size: 20, weight: .bold)
    static let title2Bold = Font.system(size: 17, weight: .bold)
    static let title2Semibold = Font.system(size: 17, weight: .semibold)
    static let title3Bold = Font.system(size: 15, weight: .bold)
    static let title3Semibold = Font.system(size: 15, weight: .semibold)
    static let title4Bold = Font.system(size: 13, weight: .bold)
    static let title5Medium = Font.system(size: 12, weight: .medium)

    // MARK: - Subtitles (Subtitle 1–3)

    static let subtitle1Semibold = Font.system(size: 14, weight: .semibold)
    static let subtitle1Bold = Font.system(size: 14, weight: .bold)
    static let subtitle2Bold = Font.system(size: 12, weight: .bold)
    static let subtitle3Semibold = Font.system(size: 10, weight: .semibold)

    // MARK: - Body text (Text 1–6)

    static let text1Regular = Font.system(size: 16, weight: .regular)
    static let text1Medium = Font.system(size: 16, weight: .medium)
    static let text1Semibold = Font.system(size: 16, weight: .semibold)
    static let text1Bold = Font.system(size: 16, weight: .bold)
    static let text2Medium = Font.system(size: 14, weight: .medium)
    static let text2Bold = Font.system(size: 14, weight: .bold)
    static let text3Regular = Font.system(size: 13, weight: .regular)
    static let text3Semibold = Font.system(size: 13, weight: .semibold)
    static let text4Medium = Font.system(size: 12, weight: .medium)
    static let text4Bold = Font.system(size: 12, weight: .bold)
    static let text5Bold = Font.system(size: 11, weight: .bold)
    static let text6Regular = Font.system(size: 10, weight: .regular)

    // MARK: - Subtext

    static let subtextMedium = Font.system(size: 13, weight: .medium)

    // MARK: - Buttons (Button 1–4)

    static let button1Semibold = Font.system(size: 16, weight: .semibold)
    static let button1Bold = Font.system(size: 16, weight: .bold)
    static let button2Bold = Font.system(size: 14, weight: .bold)
    static let button3Medium = Font.system(size: 12, weight: .medium)
    static let button4Semibold = Font.system(size: 14, weight: .semibold)
    static let buttonNumberSemibold = Font.system(size: 12, weight: .semibold)

    // MARK: - Calendar

    static let calendarTitle = Font.system(size: 30, weight: .medium)
    static let calendar1Semibold = Font.system(size: 17, weight: .semibold)
    static let calendar1Bold = Font.system(size: 17, weight: .bold)
    static let calendar2Semibold = Font.system(size: 14, weight: .semibold)
    static let calendarWeekday = Font.system(size: 11, weight: .semibold)

    // MARK: - Time format

    static let timeFormat1Medium = Font.system(size: 13, weight: .medium)
    static let timeFormat1Semibold = Font.system(size: 13, weight: .semibold)
    static let timeFormat2Semibold = Font.system(size: 12, weight: .semibold)

    // MARK: - Pickers

    static let picker1Semibold = Font.system(size: 18, weight: .semibold)
    static let picker2Semibold = Font.system(size: 16, weight: .semibold)

    // MARK: - Input

    static let inputTitle1Medium = Font.system(size: 14, weight: .medium)
    static let inputTitle2Medium = Font.system(size: 12, weight: .medium)
    static let inputText1Regular = Font.system(size: 16, weight: .regular)
    static let inputText2Semibold = Font.system(size: 14, weight: .semibold)

    // MARK: - Big text (Big text 1–6)

    static let bigText1Medium = Font.system(size: 28, weight: .medium)
    static let bigText2Medium = Font.system(size: 24, weight: .medium)
    static let bigText3Medium = Font.system(size: 20, weight: .medium)
    static let bigText3Semibold = Font.system(size: 20, weight: .semibold)
    static let bigText4Medium = Font.system(size: 18, weight: .medium)
    static let bigText5Semibold = Font.system(size: 16, weight: .semibold)
    static let bigText6Medium = Font.system(size: 14, weight: .medium)

    // MARK: - Menu & Tab

    static let menuTitleSemibold = Font.system(size: 14, weight: .semibold)
    static let tabBarLabel = Font.system(size: 10, weight: .medium)
}
