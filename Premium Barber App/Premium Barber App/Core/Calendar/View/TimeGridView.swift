import Combine
import SwiftUI

struct TimeGridView: View {
    let appointments: [Appointment]
    let showCurrentTimeIndicator: Bool
    @State private var currentTime = Date()

    private let timer = Timer.publish(every: 60, on: .main, in: .common).autoconnect()

    var body: some View {
        GeometryReader { geo in
            ScrollViewReader { proxy in
                ScrollView(.vertical, showsIndicators: false) {
                    ZStack(alignment: .topLeading) {
                        // Hour rows
                        VStack(spacing: 0) {
                            ForEach(AppSpacing.gridStartHour..<AppSpacing.gridEndHour, id: \.self) { hour in
                                HourRow(hour: hour)
                                    .frame(height: AppSpacing.hourRowHeight)
                                    .id(hour)
                            }
                        }

                        // Appointment cards
                        appointmentCardsLayer(availableWidth: geo.size.width)

                        // Current time indicator
                        if showCurrentTimeIndicator {
                            CurrentTimeIndicator(currentTime: currentTime)
                                .offset(y: yOffset(for: currentTime))
                        }
                    }
                    .frame(height: AppSpacing.totalGridHeight + AppSpacing.tabBarBottomPadding, alignment: .topLeading)
                }
                .onAppear {
                    if showCurrentTimeIndicator {
                        let hour = Calendar.current.component(.hour, from: currentTime)
                        let scrollTarget = max(hour - 1, AppSpacing.gridStartHour)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            proxy.scrollTo(scrollTarget, anchor: .top)
                        }
                    }
                }
                .onReceive(timer) { _ in
                    currentTime = .now
                }
            }
        }
    }

    // MARK: - Appointment Layout

    @ViewBuilder
    private func appointmentCardsLayer(availableWidth: CGFloat) -> some View {
        let positioned = computeOverlapColumns(appointments)
        let cardAreaWidth = availableWidth
            - AppSpacing.timeGridLeadingWidth
            - AppSpacing.screenHorizontalPadding * 2

        ForEach(positioned, id: \.appointment.id) { item in
            let colWidth = (cardAreaWidth / CGFloat(item.totalColumns)) - 4
            AppointmentCardView(
                appointment: item.appointment,
                height: cardHeight(for: item.appointment),
                isCompact: item.totalColumns > 1
            )
            .frame(width: max(colWidth, 60))
            .offset(
                x: AppSpacing.screenHorizontalPadding
                    + AppSpacing.timeGridLeadingWidth
                    + CGFloat(item.column) * (colWidth + 4),
                y: yOffset(for: item.appointment.startTime)
            )
        }
    }

    // MARK: - Positioning

    private func yOffset(for date: Date) -> CGFloat {
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: date)
        let minute = calendar.component(.minute, from: date)
        let fractionalHour = CGFloat(hour - AppSpacing.gridStartHour) + CGFloat(minute) / 60.0
        return fractionalHour * AppSpacing.hourRowHeight
    }

    private func cardHeight(for appointment: Appointment) -> CGFloat {
        max(CGFloat(appointment.durationMinutes) / 60.0 * AppSpacing.hourRowHeight - AppSpacing.cardVerticalGap, 50)
    }

    // MARK: - Overlap Algorithm

    private func computeOverlapColumns(_ appointments: [Appointment]) -> [PositionedAppointment] {
        let sorted = appointments.sorted {
            if $0.startTime == $1.startTime {
                return $0.durationMinutes > $1.durationMinutes
            }
            return $0.startTime < $1.startTime
        }

        var columnEndTimes: [Date] = []
        var assignments: [(appointment: Appointment, column: Int)] = []

        for appt in sorted {
            var placed = false
            for col in 0..<columnEndTimes.count {
                if appt.startTime >= columnEndTimes[col] {
                    columnEndTimes[col] = appt.endTime
                    assignments.append((appt, col))
                    placed = true
                    break
                }
            }
            if !placed {
                columnEndTimes.append(appt.endTime)
                assignments.append((appt, columnEndTimes.count - 1))
            }
        }

        // Group overlapping appointments to determine correct totalColumns per group
        return assignments.map { item in
            let overlapping = assignments.filter { other in
                other.appointment.startTime < item.appointment.endTime
                    && other.appointment.endTime > item.appointment.startTime
            }
            let maxCol = overlapping.map(\.column).max() ?? 0
            return PositionedAppointment(
                appointment: item.appointment,
                column: item.column,
                totalColumns: maxCol + 1
            )
        }
    }
}

private struct PositionedAppointment {
    let appointment: Appointment
    let column: Int
    let totalColumns: Int
}

#Preview {
    TimeGridView(
        appointments: MockDataProvider.todayAppointments(for: .now),
        showCurrentTimeIndicator: true
    )
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}
