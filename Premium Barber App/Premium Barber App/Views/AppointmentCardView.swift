import SwiftUI

struct AppointmentCardView: View {
    let appointment: Appointment
    let height: CGFloat

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 4) {
                Text(appointment.clientName)
                    .font(AppTypography.title3Bold)
                    .foregroundStyle(AppColors.listItemTitle)
                    .lineLimit(1)
                    .truncationMode(.tail)

                HStack(spacing: 2) {
                    Text(timeHourMinute)
                        .font(AppTypography.text3Regular)
                        .foregroundStyle(AppColors.listItem)
                    Text(timePeriod)
                        .font(AppTypography.text3Regular)
                        .foregroundStyle(AppColors.listItemTime)
                }
                .lineLimit(1)
                .layoutPriority(1)
            }

            if !appointment.services.isEmpty {
                Text(appointment.services.joined(separator: " \u{00B7} "))
                    .font(AppTypography.text4Medium)
                    .foregroundStyle(AppColors.cardText)
                    .lineLimit(2)
            }
        }
        .padding(AppSpacing.cardPadding)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .frame(height: height, alignment: .top)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
        .overlay(alignment: .topTrailing) {
            paymentBadge
                .offset(x: 8, y: -4)
        }
    }

    @ViewBuilder
    private var paymentBadge: some View {
        switch appointment.paymentStatus {
        case .failed:
            BadgeCapsule(text: "payment failed", textColor: AppColors.paymentFailedText)
        case .noCard:
            BadgeCapsule(text: "no card", textColor: AppColors.noCardText)
        case .paid:
            EmptyView()
        }
    }

    private var timeHourMinute: String {
        let formatter = AppDateFormatters.hourMinuteCompact
        let full = formatter.string(from: appointment.startTime).lowercased()
        // Strip am/pm suffix
        return full.replacingOccurrences(of: "am", with: "").replacingOccurrences(of: "pm", with: "")
    }

    private var timePeriod: String {
        Calendar.current.component(.hour, from: appointment.startTime) < 12 ? "am" : "pm"
    }
}

#Preview {
    VStack(spacing: 12) {
        AppointmentCardView(
            appointment: Appointment(
                id: UUID(),
                clientName: "john jones",
                startTime: .now,
                durationMinutes: 45,
                services: ["buzz cut"],
                paymentStatus: .failed
            ),
            height: 80
        )
        AppointmentCardView(
            appointment: Appointment(
                id: UUID(),
                clientName: "tony martinez",
                startTime: .now,
                durationMinutes: 60,
                services: ["line up", "beard trim", "razor lineup"],
                paymentStatus: .paid
            ),
            height: 100
        )
    }
    .padding()
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}
