import SwiftUI

@Observable
final class StylesViewModel {
    var outfits: [Outfit] = []
    var recommendations: [OutfitRecommendation] = []

    func loadData(from outfitService: OutfitService) {
        outfits = outfitService.outfits
        recommendations = outfitService.recommendations
    }

    func toggleFavorite(_ outfit: Outfit, in outfitService: OutfitService) {
        outfitService.toggleFavorite(outfit)
        outfits = outfitService.outfits
    }
}
