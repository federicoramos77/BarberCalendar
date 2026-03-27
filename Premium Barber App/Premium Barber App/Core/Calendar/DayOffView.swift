import SwiftUI

struct DayOffView: View {
    let isToday: Bool
    let barberName: String

    var body: some View {
        VStack(spacing: 12) {
            Spacer()

            Text("day off")
                .font(AppTypography.h2Bold)
                .foregroundStyle(AppColors.primaryText)

            Text(isToday
                 ? "enjoy your day off!"
                 : "hope it will be a good one \(barberName)")
                .font(AppTypography.text1Regular)
                .foregroundStyle(AppColors.secondaryText)

            CreamCapsuleButton(label: "update hours", action: {})

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    VStack {
        DayOffView(isToday: true, barberName: "malik")
        Divider()
        DayOffView(isToday: false, barberName: "malik")
    }
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}
