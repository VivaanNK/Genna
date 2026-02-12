import SwiftUI

@Observable
final class WardrobeViewModel {
    var selectedCategory: ClothingCategory = .tops
    var allItems: [ClothingItem] = []
    var searchText = ""

    var filteredItems: [ClothingItem] {
        let categoryItems = allItems.filter { $0.category == selectedCategory }
        if searchText.isEmpty { return categoryItems }
        return categoryItems.filter {
            $0.name.localizedCaseInsensitiveContains(searchText)
        }
    }

    func loadItems(from service: WardrobeService) {
        allItems = service.clothingItems
    }
}
