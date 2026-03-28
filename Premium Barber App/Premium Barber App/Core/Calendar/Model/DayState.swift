import Foundation

enum DayState: Equatable {
    case loading
    case error(String)
    case todayWithAppointments
    case todayEmpty
    case todayDayOff
    case futureWithAppointments
    case futureDayOff
    case futureEmpty
}
