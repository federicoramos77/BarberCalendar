import SwiftUI

// Typography styles from Figma design spec (Resources/Typography.png)
// Using Enkel Variable font. Names match Figma style names.
enum AppTypography {

    // MARK: - Headings (H1–H5)

    static let h1Bold = Font.enkel(size: 34, weight: .bold)
    static let h1Semibold = Font.enkel(size: 34, weight: .semibold)
    static let h2Bold = Font.enkel(size: 28, weight: .bold)
    static let h3Black = Font.enkel(size: 22, weight: .black)
    static let h4Bold = Font.enkel(size: 18, weight: .bold)
    static let h5Bold = Font.enkel(size: 16, weight: .bold)

    // MARK: - Titles (Title 1–5)

    static let title1Bold = Font.enkel(size: 20, weight: .bold)
    static let title2Bold = Font.enkel(size: 17, weight: .bold)
    static let title2Semibold = Font.enkel(size: 17, weight: .semibold)
    static let title3Bold = Font.enkel(size: 15, weight: .bold)
    static let title3Semibold = Font.enkel(size: 15, weight: .semibold)
    static let title4Bold = Font.enkel(size: 13, weight: .bold)
    static let title5Medium = Font.enkel(size: 12, weight: .medium)

    // MARK: - Subtitles (Subtitle 1–3)

    static let subtitle1Semibold = Font.enkel(size: 14, weight: .semibold)
    static let subtitle1Bold = Font.enkel(size: 14, weight: .bold)
    static let subtitle2Bold = Font.enkel(size: 12, weight: .bold)
    static let subtitle3Semibold = Font.enkel(size: 10, weight: .semibold)

    // MARK: - Body text (Text 1–6)

    static let text1Regular = Font.enkel(size: 16, weight: .regular)
    static let text1Medium = Font.enkel(size: 16, weight: .medium)
    static let text1Semibold = Font.enkel(size: 16, weight: .semibold)
    static let text1Bold = Font.enkel(size: 16, weight: .bold)
    static let text2Medium = Font.enkel(size: 14, weight: .medium)
    static let text2Bold = Font.enkel(size: 14, weight: .bold)
    static let text3Regular = Font.enkel(size: 13, weight: .regular)
    static let text3Semibold = Font.enkel(size: 13, weight: .semibold)
    static let text4Medium = Font.enkel(size: 12, weight: .medium)
    static let text4Bold = Font.enkel(size: 12, weight: .bold)
    static let text5Bold = Font.enkel(size: 11, weight: .bold)
    static let text6Regular = Font.enkel(size: 10, weight: .regular)

    // MARK: - Subtext

    static let subtextMedium = Font.enkel(size: 13, weight: .medium)

    // MARK: - Buttons (Button 1–4)

    static let button1Semibold = Font.enkel(size: 16, weight: .semibold)
    static let button1Bold = Font.enkel(size: 16, weight: .bold)
    static let button2Bold = Font.enkel(size: 14, weight: .bold)
    static let button3Medium = Font.enkel(size: 12, weight: .medium)
    static let button4Semibold = Font.enkel(size: 14, weight: .semibold)
    static let buttonNumberSemibold = Font.enkel(size: 12, weight: .semibold)

    // MARK: - Calendar

    static let calendarTitle = Font.enkel(size: 30, weight: .medium)
    static let calendar1Semibold = Font.enkel(size: 17, weight: .semibold)
    static let calendar1Bold = Font.enkel(size: 17, weight: .bold)
    static let calendar2Semibold = Font.enkel(size: 14, weight: .semibold)
    static let calendarWeekday = Font.enkel(size: 11, weight: .semibold)

    // MARK: - Time format

    static let timeFormat1Medium = Font.enkel(size: 13, weight: .medium)
    static let timeFormat1Semibold = Font.enkel(size: 13, weight: .semibold)
    static let timeFormat2Semibold = Font.enkel(size: 12, weight: .semibold)

    // MARK: - Pickers

    static let picker1Semibold = Font.enkel(size: 18, weight: .semibold)
    static let picker2Semibold = Font.enkel(size: 16, weight: .semibold)

    // MARK: - Input

    static let inputTitle1Medium = Font.enkel(size: 14, weight: .medium)
    static let inputTitle2Medium = Font.enkel(size: 12, weight: .medium)
    static let inputText1Regular = Font.enkel(size: 16, weight: .regular)
    static let inputText2Semibold = Font.enkel(size: 14, weight: .semibold)

    // MARK: - Big text (Big text 1–6)

    static let bigText1Medium = Font.enkel(size: 28, weight: .medium)
    static let bigText2Medium = Font.enkel(size: 24, weight: .medium)
    static let bigText3Medium = Font.enkel(size: 20, weight: .medium)
    static let bigText3Semibold = Font.enkel(size: 20, weight: .semibold)
    static let bigText4Medium = Font.enkel(size: 18, weight: .medium)
    static let bigText5Semibold = Font.enkel(size: 16, weight: .semibold)
    static let bigText6Medium = Font.enkel(size: 14, weight: .medium)

    // MARK: - Menu & Tab

    static let menuTitleSemibold = Font.enkel(size: 14, weight: .semibold)
    static let tabBarLabel = Font.enkel(size: 10, weight: .medium)
}
