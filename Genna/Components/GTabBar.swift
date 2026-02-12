import SwiftUI

struct GTabBar: View {
    @Binding var selectedTab: TabItem

    var body: some View {
        HStack {
            ForEach(TabItem.allCases) { tab in
                Spacer()
                VStack(spacing: GSpacing.xxs) {
                    Image(systemName: tab.iconName)
                        .font(.system(size: 20))
                    Text(tab.rawValue)
                        .font(GFonts.caption)
                }
                .foregroundStyle(selectedTab == tab ? GColors.tabBarActive : GColors.tabBarInactive)
                .onTapGesture {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedTab = tab
                    }
                }
                Spacer()
            }
        }
        .padding(.top, GSpacing.sm)
        .padding(.bottom, GSpacing.xl)
        .background(
            GColors.tabBarBackground
                .opacity(0.95)
        )
        .background(.ultraThinMaterial)
    }
}
