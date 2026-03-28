import Foundation

struct DayData: Identifiable, Equatable {
    let id: UUID
    let date: Date
    let appointments: [Appointment]
    let isDayOff: Bool

    var appointmentCount: Int { appointments.count }

    var dayAbbreviation: String {
        String(AppDateFormatters.dayAbbreviation.string(from: date).uppercased().prefix(2))
    }

    var dayNumber: Int {
        Calendar.current.component(.day, from: date)
    }

    var isToday: Bool {
        Calendar.current.isDateInToday(date)
    }
}
