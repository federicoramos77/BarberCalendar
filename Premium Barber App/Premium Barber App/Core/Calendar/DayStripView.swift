import SwiftUI

struct DayStripView: View {
    let days: [DayData]
    let selectedDate: Date
    let onDaySelected: (Date) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: AppSpacing.dayStripSpacing) {
                ForEach(days) { day in
                    DayStripCell(
                        day: day,
                        isSelected: Calendar.current.isDate(day.date, inSameDayAs: selectedDate)
                    )
                    .onTapGesture { onDaySelected(day.date) }
                }
            }
            .padding(.horizontal, AppSpacing.screenHorizontalPadding)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    DayStripView(
        days: MockDataProvider.weekOfDays(),
        selectedDate: .now,
        onDaySelected: { _ in }
    )
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}
