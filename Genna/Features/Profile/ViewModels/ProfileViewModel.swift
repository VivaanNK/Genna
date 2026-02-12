import SwiftUI

@Observable
final class ProfileViewModel {
    var user = UserProfile()
    var wardrobeStats: [(category: ClothingCategory, count: Int)] = []
    var totalItems = 0

    func loadData(user: UserProfile, wardrobeService: WardrobeService) {
        self.user = user
        self.totalItems = wardrobeService.totalItemCount
        self.wardrobeStats = ClothingCategory.allCases.compactMap { category in
            let count = wardrobeService.itemCount(for: category)
            return count > 0 ? (category, count) : nil
        }
    }
}
