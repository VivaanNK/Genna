import Foundation

@Observable
final class OutfitService {
    private(set) var outfits: [Outfit] = []
    private(set) var recommendations: [OutfitRecommendation] = []

    init() {
        self.outfits = MockDataService.sampleOutfits
        self.recommendations = MockDataService.sampleRecommendations
    }

    func outfits(for occasion: String) -> [Outfit] {
        outfits.filter { $0.occasion == occasion }
    }

    func toggleFavorite(_ outfit: Outfit) {
        guard let index = outfits.firstIndex(where: { $0.id == outfit.id }) else { return }
        outfits[index].isFavorite.toggle()
    }
}
