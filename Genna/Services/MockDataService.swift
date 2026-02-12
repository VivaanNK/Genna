import Foundation
import CoreGraphics

final class MockDataService {

    // MARK: - Clothing Items

    static let sampleClothingItems: [ClothingItem] = [
        // Tops
        ClothingItem(name: "White Oversized T-Shirt", category: .tops, brand: "Essentials",
                     price: 45, color: "White", imageName: "tshirt", isScanned: true),
        ClothingItem(name: "Black Graphic Hoodie", category: .tops, brand: "Stussy",
                     price: 120, color: "Black", imageName: "tshirt.fill", isScanned: true),
        ClothingItem(name: "Navy Linen Shirt", category: .tops, brand: "Uniqlo",
                     price: 39.90, color: "Navy", imageName: "tshirt", isScanned: true),
        ClothingItem(name: "Gray Crewneck Sweater", category: .tops, brand: "COS",
                     price: 89, color: "Gray", imageName: "tshirt.fill", isScanned: true),

        // Bottoms
        ClothingItem(name: "Slim Fit Dark Jeans", category: .bottoms, brand: "Levi's",
                     price: 98, color: "Dark Blue", imageName: "figure.walk", isScanned: true),
        ClothingItem(name: "Khaki Chinos", category: .bottoms, brand: "Dockers",
                     price: 65, color: "Khaki", imageName: "figure.walk", isScanned: true),
        ClothingItem(name: "Black Joggers", category: .bottoms, brand: "Nike",
                     price: 75, color: "Black", imageName: "figure.run", isScanned: true),

        // Accessories
        ClothingItem(name: "Silver Watch", category: .accessories, brand: "Seiko",
                     price: 250, color: "Silver", imageName: "watch", isScanned: true),
        ClothingItem(name: "Black Leather Belt", category: .accessories, brand: "Coach",
                     price: 68, color: "Black", imageName: "lanyardcard", isScanned: true),

        // Shoes
        ClothingItem(name: "White Sneakers", category: .shoes, brand: "Common Projects",
                     price: 425, color: "White", imageName: "shoe", isScanned: true),
        ClothingItem(name: "Brown Chelsea Boots", category: .shoes, brand: "Clarks",
                     price: 160, color: "Brown", imageName: "shoe.fill", isScanned: true),

        // Outerwear
        ClothingItem(name: "Olive Bomber Jacket", category: .outerwear, brand: "Alpha Industries",
                     price: 170, color: "Olive", imageName: "cloud.snow", isScanned: true),
    ]

    // MARK: - Outfits

    static var sampleOutfits: [Outfit] {
        let items = sampleClothingItems
        return [
            Outfit(name: "Casual Stroll",
                   description: "Perfect for a relaxed weekend outing",
                   items: [items[0], items[4], items[9]],
                   occasion: "Casual",
                   imageName: "figure.walk"),
            Outfit(name: "Street Ready",
                   description: "Urban streetwear with a clean edge",
                   items: [items[1], items[6], items[9]],
                   occasion: "Streetwear",
                   imageName: "figure.run"),
            Outfit(name: "Smart Casual",
                   description: "Business casual for the modern professional",
                   items: [items[2], items[5], items[10], items[8]],
                   occasion: "Work",
                   imageName: "briefcase"),
        ]
    }

    // MARK: - Recommendations

    static var sampleRecommendations: [OutfitRecommendation] {
        let reasons = [
            "Matches your casual style",
            "Trending in streetwear",
            "Great for your upcoming meeting"
        ]
        let confidences = [0.92, 0.87, 0.85]
        return sampleOutfits.enumerated().map { index, outfit in
            OutfitRecommendation(
                outfit: outfit,
                reason: reasons[index],
                confidence: confidences[index]
            )
        }
    }

    // MARK: - Scan Results

    static let sampleScanResults: [ScanResult] = [
        ScanResult(
            clothingItem: sampleClothingItems[0],
            status: .recognized,
            boundingBox: CGRect(x: 0.1, y: 0.15, width: 0.35, height: 0.3),
            message: "White Oversized T-Shirt - $45"
        ),
        ScanResult(
            clothingItem: sampleClothingItems[4],
            status: .recognized,
            boundingBox: CGRect(x: 0.5, y: 0.4, width: 0.4, height: 0.35),
            message: "Slim Fit Dark Jeans - $98"
        ),
        ScanResult(
            clothingItem: nil,
            status: .needsBetterView,
            boundingBox: CGRect(x: 0.15, y: 0.6, width: 0.3, height: 0.25),
            message: "Couldn't identify - Move closer"
        ),
    ]

    // MARK: - Calendar & Weather

    static let sampleEvent = CalendarEvent(
        title: "Design Review",
        location: "Conference Room"
    )

    static let sampleWeather = WeatherInfo(
        temperature: 72,
        condition: "Sunny",
        iconName: "sun.max.fill"
    )

    // MARK: - Chat Messages

    static let sampleMessages: [ChatMessage] = [
        ChatMessage(text: "Hey Vivaan! Let me know if you need anything!", sender: .genna),
    ]
}
