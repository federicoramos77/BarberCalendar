import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        HStack(spacing: 8) {
            Image("icon-no-bookings")
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 16, height: 16)
                .foregroundStyle(AppColors.subheadline)

            Text("nothing booked yet")
                .font(AppTypography.subtitle2Semibold)
                .foregroundStyle(AppColors.subheadline)
        }
        .padding(.vertical, 12)
    }
}

#Preview {
    EmptyStateView()
        .background(AppColors.screenBackground)
        .preferredColorScheme(.dark)
}
