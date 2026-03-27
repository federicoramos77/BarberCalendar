import SwiftUI

struct DayStripCell: View {
    let day: DayData
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 4) {
            Text(day.dayAbbreviation)
                .font(AppTypography.calendarWeekday)
                .foregroundStyle(isSelected ? AppColors.primaryText : AppColors.secondaryText)

            VStack(spacing: 2) {
                Text("\(day.dayNumber)")
                    .font(AppTypography.calendar1Semibold)
                    .foregroundStyle(AppColors.primaryText)

                // Appointment count or day-off icon
                if day.isDayOff {
                    Image("icon-day-off")
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 12, height: 12)
                        .foregroundStyle(isSelected ? AppColors.primaryText : AppColors.tertiaryText)
                } else {
                    Text("\(day.appointmentCount)")
                        .font(AppTypography.text6Regular)
                        .foregroundStyle(isSelected ? AppColors.primaryText : AppColors.secondaryText)
                }
            }
            .frame(width: 40, height: 46)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? AppColors.todayHighlight : .clear)
            )
        }
        .frame(width: AppSpacing.dayStripItemWidth)
    }
}

#Preview {
    HStack {
        DayStripCell(
            day: DayData(id: UUID(), date: .now, appointments: [], isDayOff: false),
            isSelected: true
        )
        DayStripCell(
            day: DayData(id: UUID(), date: .now.addingTimeInterval(86400), appointments: [], isDayOff: true),
            isSelected: false
        )
    }
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}
