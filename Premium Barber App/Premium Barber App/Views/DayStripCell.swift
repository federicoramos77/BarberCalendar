import SwiftUI

struct DayStripCell: View {
    let day: DayData
    let isSelected: Bool

    private var isPast: Bool {
        !day.isToday && day.date < Calendar.current.startOfDay(for: .now)
    }

    private var dayNumberColor: Color {
        if isSelected { return AppColors.primaryText }
        if isPast { return AppColors.pastDay }
        return AppColors.primaryText
    }

    private var dayAbbreviationColor: Color {
        if isSelected { return AppColors.primaryText }
        if isPast { return AppColors.pastDay }
        return AppColors.secondaryText
    }

    private var countColor: Color {
        if isSelected { return AppColors.primaryText }
        if isPast { return AppColors.pastDay }
        return AppColors.secondaryText
    }

    var body: some View {
        VStack(spacing: 4) {
            Text(day.dayAbbreviation)
                .font(AppTypography.calendarWeekday)
                .foregroundStyle(dayAbbreviationColor)

            VStack(spacing: 2) {
                Text("\(day.dayNumber)")
                    .font(AppTypography.calendar1Semibold)
                    .foregroundStyle(dayNumberColor)

                if day.isDayOff {
                    Image(systemName: "moon")
                        .font(.system(size: 9))
                        .foregroundStyle(isPast ? AppColors.pastDay : AppColors.tertiaryText)
                } else {
                    Text("\(day.appointmentCount)")
                        .font(AppTypography.text6Regular)
                        .foregroundStyle(countColor)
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
            day: DayData(id: UUID(), date: .now.addingTimeInterval(-86400), appointments: [], isDayOff: false),
            isSelected: false
        )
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
