import Foundation

enum AppDateFormatters {
    static let hourMinuteAMPM: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        return f
    }()

    static let hourMinuteCompact: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "h:mma"
        return f
    }()

    static let hourAMPM: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "h a"
        return f
    }()

    static let monthFull: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "MMMM"
        return f
    }()

    static let dayAbbreviation: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "EE"
        return f
    }()
}
