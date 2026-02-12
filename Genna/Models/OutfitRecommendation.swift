import Foundation

struct OutfitRecommendation: Identifiable, Codable {
    let id: UUID
    var outfit: Outfit
    var reason: String
    var confidence: Double
    var isNew: Bool

    init(
        id: UUID = UUID(),
        outfit: Outfit,
        reason: String = "",
        confidence: Double = 0.85,
        isNew: Bool = true
    ) {
        self.id = id
        self.outfit = outfit
        self.reason = reason
        self.confidence = confidence
        self.isNew = isNew
    }
}
