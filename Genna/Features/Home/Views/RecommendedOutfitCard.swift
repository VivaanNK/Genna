import SwiftUI

struct RecommendedOutfitCard: View {
    let recommendation: OutfitRecommendation

    var body: some View {
        VStack(alignment: .leading, spacing: GSpacing.sm) {
            // Outfit image placeholder
            ZStack {
                RoundedRectangle(cornerRadius: GShapes.cardRadius)
                    .fill(GColors.cardBackgroundLight)
                    .frame(height: 180)

                VStack(spacing: GSpacing.xs) {
                    Image(systemName: recommendation.outfit.imageName)
                        .font(.system(size: 48))
                        .foregroundStyle(GColors.primaryLight)

                    // Show item icons
                    HStack(spacing: GSpacing.xs) {
                        ForEach(recommendation.outfit.items.prefix(3)) { item in
                            Image(systemName: item.imageName)
                                .font(.system(size: 16))
                                .foregroundStyle(GColors.textSecondary)
                                .padding(6)
                                .background(GColors.surfaceElevated)
                                .clipShape(Circle())
                        }
                    }
                }
            }

            VStack(alignment: .leading, spacing: GSpacing.xxs) {
                Text(recommendation.outfit.name)
                    .font(GFonts.headline)
                    .foregroundStyle(GColors.textPrimary)

                Text(recommendation.outfit.description)
                    .font(GFonts.caption)
                    .foregroundStyle(GColors.textSecondary)
                    .lineLimit(2)
            }

            HStack {
                GBadge(text: recommendation.outfit.occasion)

                Spacer()

                GButton(title: "Try on", style: .primary, icon: "sparkles") {}
            }
        }
        .padding(GSpacing.md)
        .background(GColors.cardBackground)
        .clipShape(GShapes.cardShape)
        .frame(width: 260)
    }
}
