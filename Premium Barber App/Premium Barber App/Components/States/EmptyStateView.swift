import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        HStack(spacing: 8) {
            Image("icon-no-bookings")
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 20, height: 20)
                .foregroundStyle(AppColors.secondaryText)

            Text("nothing booked yet")
                .font(AppTypography.text1Regular)
                .foregroundStyle(AppColors.secondaryText)
        }
        .padding(.vertical, 12)
    }
}

#Preview {
    EmptyStateView()
        .background(AppColors.screenBackground)
        .preferredColorScheme(.dark)
}
