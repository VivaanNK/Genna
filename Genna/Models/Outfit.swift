import Foundation

struct Outfit: Identifiable, Codable {
    let id: UUID
    var name: String
    var description: String
    var items: [ClothingItem]
    var occasion: String
    var imageName: String
    var isFavorite: Bool

    init(
        id: UUID = UUID(),
        name: String,
        description: String = "",
        items: [ClothingItem] = [],
        occasion: String = "Casual",
        imageName: String = "sparkles",
        isFavorite: Bool = false
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.items = items
        self.occasion = occasion
        self.imageName = imageName
        self.isFavorite = isFavorite
    }
}
