import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 1

    private let tabs: [TabItem] = {
        let month = AppDateFormatters.monthFull.string(from: Date()).lowercased()
        return [
            TabItem(id: 0, label: "today", activeIcon: "icon-home-fill", inactiveIcon: "icon-home-outline"),
            TabItem(id: 1, label: month, activeIcon: "icon-calendar-fill", inactiveIcon: "icon-calendar-outline"),
            TabItem(id: 2, label: "clients", activeIcon: "icon-clients-fill", inactiveIcon: "icon-clients-outline"),
            TabItem(id: 3, label: "payouts", activeIcon: "icon-payouts-fill", inactiveIcon: "icon-payouts-outline"),
        ]
    }()

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case 1: CalendarDayView()
                case 4: ErrorStateView(onRetry: { selectedTab = 1 })
                default: placeholderTab(tabs.first(where: { $0.id == selectedTab })?.label ?? "")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            FloatingTabBar(selectedTab: $selectedTab, tabs: tabs) {
                Button(action: { selectedTab = 4 }) {
                    Circle()
                        .fill(AppColors.tabBarBackground)
                        .frame(width: 56)
                        .compatGlass()
                        .overlay(
                            Circle()
                                .overlay(
                                    Image("Profile")
                                        .resizable()
                                        .scaledToFill()
                                )
                                .frame(width: 48)
                                .clipShape(Circle())
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .ignoresSafeArea(edges: .bottom)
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
