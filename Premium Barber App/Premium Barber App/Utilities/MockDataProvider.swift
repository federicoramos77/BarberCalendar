import Foundation

enum MockDataProvider {

    static func weekOfDays() -> [DayData] {
        (-3...3).map { offset in
            let date = calendar.date(byAdding: .day, value: offset, to: startOfToday)!
            switch offset {
            case -3:
                return DayData(
                    id: UUID(),
                    date: date,
                    appointments: generateAppointments(count: 16, for: date),
                    isDayOff: false
                )
            case -2:
                return DayData(id: UUID(), date: date, appointments: [], isDayOff: true)
            case -1:
                return DayData(
                    id: UUID(),
                    date: date,
                    appointments: generateAppointments(count: 14, for: date),
                    isDayOff: false
                )
            case 0:
                let todayOff = ProcessInfo.processInfo.environment["TODAY_OFF"] == "true"
                return DayData(
                    id: UUID(),
                    date: date,
                    appointments: todayOff ? [] : todayAppointments(for: date),
                    isDayOff: todayOff
                )
            case 1:
                return DayData(
                    id: UUID(),
                    date: date,
                    appointments: generateAppointments(count: 9, for: date),
                    isDayOff: false
                )
            case 2:
                return DayData(id: UUID(), date: date, appointments: [], isDayOff: true)
            case 3:
                // Future empty day — no appointments, not a day off
                return DayData(id: UUID(), date: date, appointments: [], isDayOff: false)
            default:
                return DayData(id: UUID(), date: date, appointments: [], isDayOff: false)
            }
        }
    }

    // MARK: - Today's detailed appointments

    static func todayAppointments(for date: Date) -> [Appointment] {
        [
            Appointment(
                id: UUID(),
                clientName: "john jones",
                startTime: makeDate(hour: 13, minute: 0, on: date),
                durationMinutes: 45,
                services: ["buzz cut"],
                paymentStatus: .paid
            ),
            Appointment(
                id: UUID(),
                clientName: "tony martinez",
                startTime: makeDate(hour: 14, minute: 45, on: date),
                durationMinutes: 60,
                services: ["line up", "beard trim", "razor lineup"],
                paymentStatus: .paid
            ),
            Appointment(
                id: UUID(),
                clientName: "james carter",
                startTime: makeDate(hour: 15, minute: 30, on: date),
                durationMinutes: 60,
                services: ["skin fade", "beard trim"],
                paymentStatus: .failed
            ),
            Appointment(
                id: UUID(),
                clientName: "darius wright",
                startTime: makeDate(hour: 17, minute: 0, on: date),
                durationMinutes: 45,
                services: ["hot towel shave"],
                paymentStatus: .noCard
            ),
            Appointment(
                id: UUID(),
                clientName: "alex thompson",
                startTime: makeDate(hour: 18, minute: 0, on: date),
                durationMinutes: 45,
                services: ["fade", "lineup", "beard shape"],
                paymentStatus: .paid
            ),
        ]
    }

    // MARK: - Helpers

    private static let calendar = Calendar.current
    private static let startOfToday = Calendar.current.startOfDay(for: Date())

    private static func makeDate(hour: Int, minute: Int = 0, on date: Date) -> Date {
        let start = calendar.startOfDay(for: date)
        return calendar.date(bySettingHour: hour, minute: minute, second: 0, of: start)!
    }

    private static func generateAppointments(count: Int, for date: Date) -> [Appointment] {
        let names = [
            "malik johnson", "darius wright", "alex thompson",
            "chris morgan", "jaylen brown", "omar hassan",
            "devon king", "marcus lee", "tyrone jackson",
            "isaiah bell", "kevin ross", "andre davis",
            "rashid ali", "calvin reed", "brian cole",
            "nathan price", "liam ford", "elijah brooks",
        ]
        let allServices = [
            ["buzz cut"], ["line up", "beard trim"], ["skin fade"],
            ["hot towel shave"], ["fade", "lineup"], ["beard shape"],
            ["razor lineup"], ["taper fade", "beard trim"],
            ["mohawk", "edge up"], ["flat top"],
        ]
        let statuses: [Appointment.PaymentStatus] = [.paid, .paid, .paid, .failed, .noCard]

        let seed = calendar.component(.day, from: date)

        return (0..<min(count, names.count)).map { i in
            let hour = 9 + (i * 45) / 60
            let minute = (i * 45) % 60
            let nameIndex = (i + seed) % names.count
            let serviceIndex = (i + seed * 3) % allServices.count
            let statusIndex = (i + seed) % statuses.count
            let durationIndex = (i + seed) % 3
            return Appointment(
                id: UUID(),
                clientName: names[nameIndex],
                startTime: makeDate(hour: hour, minute: minute, on: date),
                durationMinutes: [45, 60, 75][durationIndex],
                services: allServices[serviceIndex],
                paymentStatus: statuses[statusIndex]
            )
        }
    }
}
