import Foundation

enum ClothingCategory: String, CaseIterable, Identifiable, Codable {
    case tops = "Tops"
    case bottoms = "Bottoms"
    case outerwear = "Outerwear"
    case shoes = "Shoes"
    case accessories = "Accessories"
    case dresses = "Dresses"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .tops: return "tshirt"
        case .bottoms: return "figure.walk"
        case .outerwear: return "cloud.snow"
        case .shoes: return "shoe"
        case .accessories: return "watch"
        case .dresses: return "figure.dress.line.vertical.figure"
        }
    }
}
