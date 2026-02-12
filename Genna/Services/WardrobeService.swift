import Foundation

@Observable
final class WardrobeService {
    private(set) var clothingItems: [ClothingItem] = []

    init() {
        self.clothingItems = MockDataService.sampleClothingItems
    }

    func items(for category: ClothingCategory) -> [ClothingItem] {
        clothingItems.filter { $0.category == category }
    }

    func addItem(_ item: ClothingItem) {
        clothingItems.append(item)
    }

    func removeItem(_ item: ClothingItem) {
        clothingItems.removeAll { $0.id == item.id }
    }

    var totalItemCount: Int { clothingItems.count }

    func itemCount(for category: ClothingCategory) -> Int {
        items(for: category).count
    }
}
