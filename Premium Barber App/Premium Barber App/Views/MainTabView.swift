import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 1

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case 0: placeholderTab("today")
                case 1: CalendarDayView()
                case 2: placeholderTab("clients")
                case 3: placeholderTab("payouts")
                default: placeholderTab("today")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            HStack(spacing: 0) {
                tabItem(activeIcon: "icon-home-fill", inactiveIcon: "icon-home-outline", label: "today", tag: 0)
                tabItem(activeIcon: "icon-calendar-fill", inactiveIcon: "icon-calendar-outline", label: "august", tag: 1)
                tabItem(activeIcon: "icon-clients-fill", inactiveIcon: "icon-clients-outline", label: "clients", tag: 2)
                tabItem(activeIcon: "icon-payouts-fill", inactiveIcon: "icon-payouts-outline", label: "payouts", tag: 3)

                Button(action: {}) {
                    Circle()
                        .fill(AppColors.elevatedSurface)
                        .frame(width: 36, height: 36)
                        .overlay(
                            Image(systemName: "person.fill")
                                .font(.system(size: 16))
                                .foregroundStyle(AppColors.secondaryText)
                        )
                }
                .frame(maxWidth: .infinity)
            }
            .padding(.top, 10)
            .padding(.bottom, 28)
            .background(AppColors.screenBackground)
        }
        .ignoresSafeArea(edges: .bottom)
    }

    private func tabItem(activeIcon: String, inactiveIcon: String, label: String, tag: Int) -> some View {
        let isActive = selectedTab == tag
        return Button(action: { selectedTab = tag }) {
            VStack(spacing: 4) {
                ZStack {
                    if isActive {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(AppColors.cardBackground)
                            .frame(width: 36, height: 28)
                    }
                    Image(isActive ? activeIcon : inactiveIcon)
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 22, height: 22)
                }
                .frame(height: 28)

                Text(label)
                    .font(AppTypography.tabBarLabel)
            }
            .foregroundStyle(isActive ? AppColors.tabBarActive : AppColors.tabBarInactive)
            .frame(maxWidth: .infinity)
        }
    }

    private func placeholderTab(_ name: String) -> some View {
        ZStack {
            AppColors.screenBackground.ignoresSafeArea()
            Text(name)
                .font(AppTypography.text1Regular)
                .foregroundStyle(AppColors.secondaryText)
        }
    }
}

#Preview {
    MainTabView()
        .preferredColorScheme(.dark)
}
