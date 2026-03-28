import SwiftUI

struct HeaderView: View {
    let monthName: String
    let showTodayPill: Bool
    let onTodayTapped: () -> Void
    let onChevronTapped: () -> Void

    var body: some View {
        HStack(alignment: .center) {
            Text(monthName)
                .font(AppTypography.calendarTitle)
                .foregroundStyle(AppColors.primaryText)

            Spacer()

            if showTodayPill {
                Button(action: onTodayTapped) {
                    Text("today")
                        .font(AppTypography.button2Bold)
                        .foregroundStyle(AppColors.listItemTitle)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .frame(height: 40)
                        .background(AppColors.elevatedSurface)
                        .clipShape(Capsule())
                        .compatGlass()
                }
            }

            Button(action: onChevronTapped) {
                Image("icon-caret-down")
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                    .foregroundStyle(AppColors.listItemTitle)
                    .frame(width: 40, height: 40)
                    .background(AppColors.cardBackground)
                    .clipShape(Circle())
                    .compatGlass()
            }
        }
        .padding(.horizontal, AppSpacing.screenHorizontalPadding)
        .padding(.top, 8)
        .padding(.bottom, 4)
    }
}

#Preview {
    HeaderView(
        monthName: "march",
        showTodayPill: true,
        onTodayTapped: {},
        onChevronTapped: {}
    )
    .background(AppColors.screenBackground)
    .preferredColorScheme(.dark)
}
