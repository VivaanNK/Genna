import SwiftUI

enum TabItem: String, CaseIterable, Identifiable {
    case home = "Home"
    case styles = "Styles"
    case shopping = "Shopping"
    case profile = "You"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .home: return "house.fill"
        case .styles: return "sparkles"
        case .shopping: return "bag.fill"
        case .profile: return "person.fill"
        }
    }
}

@Observable
final class AppState {
    var currentUser = UserProfile()
    var selectedTab: TabItem = .home
    var isShowingScanner = false

    let wardrobeService: WardrobeService
    let outfitService: OutfitService
    let chatService: ChatService

    init() {
        self.wardrobeService = WardrobeService()
        self.outfitService = OutfitService()
        self.chatService = ChatService()
    }
}
