import SwiftUI

struct TabItem: Identifiable {
    let id: Int
    let label: String
    let activeIcon: String
    let inactiveIcon: String
    let isSystemIcon: Bool

    init(id: Int, label: String, activeIcon: String, inactiveIcon: String, isSystemIcon: Bool = false) {
        self.id = id
        self.label = label
        self.activeIcon = activeIcon
        self.inactiveIcon = inactiveIcon
        self.isSystemIcon = isSystemIcon
    }
}

struct FloatingTabBar: View {
    @Binding var selectedTab: Int
    let tabs: [TabItem]
    var trailingItem: TabItem?

    var body: some View {
        HStack(spacing: 12) {
            HStack(spacing: 0) {
                ForEach(tabs) { tab in
                    tabButton(tab)
                }
            }
            .padding(.horizontal, 6)
            .padding(.vertical, 6)
            .background(AppColors.tabBarBackground, in: Capsule())
            .glassEffect()

            if let trailing = trailingItem {
                tabButton(trailing, isCircle: true)
            }
        }
        .padding(.horizontal, 12)
        .padding(.bottom, 20)
    }

    private func tabButton(_ tab: TabItem, isCircle: Bool = false) -> some View {
        let isActive = selectedTab == tab.id
        return Button(action: { selectedTab = tab.id }) {
            VStack(spacing: 3) {
                Group {
                    if tab.isSystemIcon {
                        Image(systemName: isActive ? tab.activeIcon : tab.inactiveIcon)
                            .resizable()
                            .scaledToFit()
                    } else {
                        Image(isActive ? tab.activeIcon : tab.inactiveIcon)
                            .renderingMode(.template)
                            .resizable()
                            .scaledToFit()
                    }
                }
                .frame(width: 20, height: 20)

                Text(tab.label)
                    .font(AppTypography.tabBarLabel)
            }
            .frame(width: isCircle ? 56 : 70, height: 48)
            .foregroundStyle(AppColors.tabBar)
            .background(
                Group {
                    if isCircle {
                        Circle().fill(AppColors.tabBarBackground)
                    } else {
                        RoundedRectangle(cornerRadius: 25)
                            .fill(isActive ? AppColors.elevatedSurface : .clear)
                    }
                }
            )
            .conditionalGlass(isCircle)
        }
    }
}

private extension View {
    @ViewBuilder
    func conditionalGlass(_ apply: Bool) -> some View {
        if apply {
            self.glassEffect()
        } else {
            self
        }
    }
}
