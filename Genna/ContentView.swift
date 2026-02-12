import SwiftUI

struct ContentView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        @Bindable var state = appState

        ZStack(alignment: .bottom) {
            Group {
                switch appState.selectedTab {
                case .home:
                    NavigationStack {
                        HomeView()
                    }
                case .styles:
                    NavigationStack {
                        StylesView()
                    }
                case .shopping:
                    NavigationStack {
                        ShoppingView()
                    }
                case .profile:
                    NavigationStack {
                        ProfileView()
                    }
                }
            }
            .padding(.bottom, 70)

            GTabBar(selectedTab: $state.selectedTab)
        }
        .background(GColors.background)
        .ignoresSafeArea(.keyboard)
        .fullScreenCover(isPresented: $state.isShowingScanner) {
            ScanningView()
        }
    }
}
