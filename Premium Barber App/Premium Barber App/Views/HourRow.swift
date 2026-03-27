import SwiftUI

struct HourRow: View {
    let hour: Int

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Text(hourString)
                .font(AppTypography.timeFormat1Medium)
                .foregroundStyle(AppColors.secondaryText)
                .frame(width: AppSpacing.timeGridLeadingWidth, alignment: .leading)
                .offset(y: -7)

            DashedLine()
                .stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                .foregroundStyle(AppColors.gridLine)
                .frame(height: 1)
        }
        .padding(.leading, AppSpacing.screenHorizontalPadding)
    }

    private var hourString: String {
        let date = Calendar.current.date(bySettingHour: hour, minute: 0, second: 0, of: .now)!
        return AppDateFormatters.hourAMPM.string(from: date).lowercased()
    }
}

private struct DashedLine: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.width, y: rect.midY))
        return path
    }
}

#Preview {
    VStack(spacing: 0) {
        HourRow(hour: 9)
            .frame(height: AppSpacing.hourRowHeight)
        HourRow(hour: 10)
            .frame(height: AppSpacing.hourRowHeight)
        HourRow(hour: 11)
            .frame(height: AppSpacing.hourRowHeight)
    }
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}
