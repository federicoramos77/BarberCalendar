import SwiftUI

struct ErrorStateView: View {
    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            Spacer()

            Text("something went wrong")
                .font(AppTypography.h3Black)
                .foregroundStyle(AppColors.primaryText)

            Text("check your connection and try again")
                .font(AppTypography.text2Medium)
                .foregroundStyle(AppColors.secondaryText)
                .multilineTextAlignment(.center)

            CreamCapsuleButton(label: "try again", action: onRetry)

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    ErrorStateView(onRetry: {})
        .background(AppColors.screenBackground)
        .preferredColorScheme(.dark)
}
