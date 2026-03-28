import SwiftUI

struct DayOffView: View {
    let isToday: Bool
    let barberName: String

    var body: some View {
        VStack(spacing: 12) {
            Spacer()

            Text("day off")
                .font(AppTypography.h4Bold)
                .foregroundStyle(AppColors.primaryText)

            Text(isToday ? "enjoy your day off!" : "hope it will be a good one \(barberName)")
                .font(AppTypography.text2Medium)
                .foregroundStyle(AppColors.subheadline)

            Button(action: {}) {
                Text("update hours")
                    .font(AppTypography.button1Bold)
                    .foregroundStyle(AppColors.listItemTitle)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(AppColors.darkButtonFill)
                    .clipShape(Capsule())
            }
            .padding(.top, 8)

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    VStack {
        DayOffView(isToday: true, barberName: "malik")
    }
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}

#Preview {
    VStack {
        DayOffView(isToday: false, barberName: "malik")
    }
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}
