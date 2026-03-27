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
            
            HStack(spacing: 12) {
                HStack(spacing: 0) {
                    tabItem(activeIcon: "icon-home-fill", inactiveIcon: "icon-home-outline", label: "today", tag: 0)
                    tabItem(activeIcon: "icon-calendar-fill", inactiveIcon: "icon-calendar-outline", label: "august", tag: 1)
                    tabItem(activeIcon: "icon-clients-fill", inactiveIcon: "icon-clients-outline", label: "clients", tag: 2)
                    tabItem(activeIcon: "icon-payouts-fill", inactiveIcon: "icon-payouts-outline", label: "payouts", tag: 3)
                }
                .padding(.horizontal, 6)
                .padding(.vertical, 6)
                .background(AppColors.tabBarBackground, in: Capsule())
                .glassEffect()
                
                Button(action: {}) {
                    VStack(spacing: 3) {
                        Image(systemName: "person.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)

                        Text("profile")
                            .font(AppTypography.tabBarLabel)
                    }
                    .frame(width: 56, height: 48)
                    .foregroundStyle(AppColors.tabBar)
                    .background(
                        Circle()
                            .fill(AppColors.tabBarBackground)
                    )
                    .glassEffect()
                }
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 20)
        }
        .ignoresSafeArea(edges: .bottom)
    }
    
    private func tabItem(activeIcon: String, inactiveIcon: String, label: String, tag: Int) -> some View {
        let isActive = selectedTab == tag
        return Button(action: { selectedTab = tag }) {
            VStack(spacing: 3) {
                Image(isActive ? activeIcon : inactiveIcon)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                
                Text(label)
                    .font(AppTypography.tabBarLabel)
            }
            .frame(width: 70, height: 48)
            .foregroundStyle(AppColors.tabBar)
            .background(
                RoundedRectangle(cornerRadius: 25)
                    .fill(isActive ? AppColors.elevatedSurface : .clear)
            )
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
