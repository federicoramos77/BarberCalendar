import Foundation

struct Appointment: Identifiable, Equatable {
    let id: UUID
    let clientName: String
    let startTime: Date
    let durationMinutes: Int
    let services: [String]
    let paymentStatus: PaymentStatus

    var endTime: Date {
        Calendar.current.date(byAdding: .minute, value: durationMinutes, to: startTime)!
    }

    enum PaymentStatus: String, Equatable {
        case paid
        case failed
        case noCard
    }
}
