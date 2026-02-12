import SwiftUI

@Observable
final class ShoppingViewModel {
    var suggestedItems: [ClothingItem] = []

    func loadData() {
        // Mock: suggest items that complement the user's wardrobe
        suggestedItems = [
            ClothingItem(name: "Beige Cargo Pants", category: .bottoms, brand: "Carhartt WIP",
                         price: 128, color: "Beige", imageName: "figure.walk"),
            ClothingItem(name: "Oversized Denim Jacket", category: .outerwear, brand: "Levi's",
                         price: 148, color: "Blue", imageName: "cloud.snow"),
            ClothingItem(name: "Minimal Crossbody Bag", category: .accessories, brand: "Aesther Ekme",
                         price: 295, color: "Black", imageName: "bag"),
            ClothingItem(name: "Chunky Loafers", category: .shoes, brand: "Dr. Martens",
                         price: 180, color: "Black", imageName: "shoe.fill"),
            ClothingItem(name: "Striped Polo Shirt", category: .tops, brand: "Ralph Lauren",
                         price: 110, color: "Navy/White", imageName: "tshirt"),
            ClothingItem(name: "Wool Blend Scarf", category: .accessories, brand: "Acne Studios",
                         price: 220, color: "Gray", imageName: "lanyardcard"),
        ]
    }
}
