import SwiftUI

struct DayStripCell: View {
    let day: DayData
    let isSelected: Bool

    private var isPast: Bool {
        !day.isToday && day.date < Calendar.current.startOfDay(for: .now)
    }

    private var dayNumberColor: Color {
        if isPast { return AppColors.pastDay }
        if isSelected { return AppColors.calendarTitle }
        return AppColors.primaryText
    }

    private var secondaryColor: Color {
        if isPast { return AppColors.pastDay }
        if isSelected { return AppColors.calendarTitle }
        return AppColors.secondaryText
    }

    var body: some View {
        VStack(spacing: AppSpacing.dayStripSpacing) {
            Text(day.dayAbbreviation)
                .font(AppTypography.calendarWeekday)
                .foregroundStyle(secondaryColor)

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
                    .foregroundStyle(secondaryColor)
            }
            
        }
        .frame(width: AppSpacing.dayStripItemWidth, height: AppSpacing.dayStripItemHeight, alignment: .center)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .stroke(AppColors.todayHighlight, lineWidth: isSelected ? 1 : 0)
        )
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
