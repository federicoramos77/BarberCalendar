import SwiftUI

struct HourRow: View {
    let hour: Int

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            HStack(spacing: 4) {
                Text(hourNumber)
                    .font(AppTypography.timeFormat1Semibold)
                    .foregroundStyle(AppColors.pickerTextList2)
                Text(hourPeriod)
                    .font(AppTypography.subtitle2Semibold)
                    .foregroundStyle(AppColors.pickerTimeFormat)
            }
            .frame(width: AppSpacing.timeGridLeadingWidth, alignment: .leading)
            .offset(y: -7)

            DashedLine()
                .stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                .foregroundStyle(AppColors.gridLine)
                .frame(height: 1)
        }
        .padding(.leading, AppSpacing.screenHorizontalPadding)
    }

    private var hourNumber: String {
        let h = hour % 12
        return h == 0 ? "12" : "\(h)"
    }

    private var hourPeriod: String {
        hour < 12 ? "am" : "pm"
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
