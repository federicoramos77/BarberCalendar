import SwiftUI

@Observable
final class CalendarDayViewModel {
    var dayState: DayState = .loading
    var selectedDate: Date = .now
    var weekDays: [DayData] = []

    var currentMonth: String {
        AppDateFormatters.monthFull.string(from: selectedDate).lowercased()
    }

    var isSelectedDateToday: Bool {
        Calendar.current.isDateInToday(selectedDate)
    }

    var showTodayPill: Bool {
        !isSelectedDateToday
    }

    var appointments: [Appointment] {
        weekDays.first(where: { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) })?.appointments ?? []
    }

    init() {
        weekDays = MockDataProvider.weekOfDays()
    }

    func loadInitialData() {
        dayState = .loading
        Task {
            try? await Task.sleep(for: .seconds(1.5))
            selectDate(.now)
        }
    }

    func selectDate(_ date: Date) {
        selectedDate = date

        guard let dayData = weekDays.first(where: {
            Calendar.current.isDate($0.date, inSameDayAs: date)
        }) else {
            dayState = .error("could not load this day")
            return
        }

        let isToday = Calendar.current.isDateInToday(date)

        if dayData.isDayOff {
            dayState = isToday ? .todayDayOff : .futureDayOff
        } else if dayData.appointments.isEmpty {
            dayState = isToday ? .todayEmpty : .futureEmpty
        } else {
            dayState = isToday ? .todayWithAppointments : .futureWithAppointments
        }
    }

    func tapTodayPill() {
        selectDate(.now)
    }

    func retry() {
        loadInitialData()
    }
}
