import Foundation

struct ClothingItem: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var category: ClothingCategory
    var brand: String
    var price: Double?
    var color: String
    var imageName: String
    var isScanned: Bool
    var dateAdded: Date
    var productURL: String?

    init(
        id: UUID = UUID(),
        name: String,
        category: ClothingCategory,
        brand: String = "",
        price: Double? = nil,
        color: String = "",
        imageName: String = "tshirt",
        isScanned: Bool = false,
        dateAdded: Date = Date(),
        productURL: String? = nil
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.brand = brand
        self.price = price
        self.color = color
        self.imageName = imageName
        self.isScanned = isScanned
        self.dateAdded = dateAdded
        self.productURL = productURL
    }
}
