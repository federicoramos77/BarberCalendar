import SwiftUI

struct CurrentTimeIndicator: View {
    let currentTime: Date

    private var timeString: String {
        AppDateFormatters.hourMinuteCompact.string(from: currentTime).lowercased()
    }

    var body: some View {
        HStack(spacing: 0) {
            Text(timeString)
                .font(AppTypography.timeFormat2Semibold)
                .foregroundStyle(AppColors.primaryText)
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(AppColors.currentTimeGreen)
                .clipShape(Capsule())

            Rectangle()
                .fill(AppColors.currentTimeGreen)
                .frame(height: 2)
        }
    }
}

#Preview {
    CurrentTimeIndicator(currentTime: .now)
        .background(AppColors.screenBackground)
        .preferredColorScheme(.dark)
}
