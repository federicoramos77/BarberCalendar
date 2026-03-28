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

struct FloatingTabBar<Trailing: View>: View {
    @Binding var selectedTab: Int
    let tabs: [TabItem]
    let trailing: Trailing
    @Namespace private var tabNamespace

    init(selectedTab: Binding<Int>, tabs: [TabItem], @ViewBuilder trailing: () -> Trailing) {
        self._selectedTab = selectedTab
        self.tabs = tabs
        self.trailing = trailing()
    }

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
            .compatGlass()

            trailing
        }
        .padding(.horizontal, 12)
        .padding(.bottom, 20)
    }

    private func tabButton(_ tab: TabItem) -> some View {
        let isActive = selectedTab == tab.id
        return Button(action: {
            if #available(iOS 26.0, *) {
                selectedTab = tab.id
            } else {
                withAnimation(.snappy(duration: 0.25)) {
                    selectedTab = tab.id
                }
            }
        }) {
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
            .frame(width: 70, height: 48)
            .foregroundStyle(AppColors.tabBar)
            .background {
                if isActive {
                    if #available(iOS 26.0, *) {
                        RoundedRectangle(cornerRadius: 25)
                            .fill(AppColors.elevatedSurface)
                    } else {
                        RoundedRectangle(cornerRadius: 25)
                            .fill(AppColors.elevatedSurface)
                            .matchedGeometryEffect(id: "activeTab", in: tabNamespace)
                    }
                }
            }
        }
        .buttonStyle(.plain)
    }
}

extension FloatingTabBar where Trailing == EmptyView {
    init(selectedTab: Binding<Int>, tabs: [TabItem]) {
        self.init(selectedTab: selectedTab, tabs: tabs) { EmptyView() }
    }
}
