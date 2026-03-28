import CoreText
import Foundation

enum FontRegistration {
    static func registerFonts() {
        guard let url = Bundle.main.url(forResource: "Enkel-VariableVF", withExtension: "ttf") else {
            return
        }
        CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
    }
}
