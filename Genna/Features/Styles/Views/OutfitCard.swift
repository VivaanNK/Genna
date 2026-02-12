import SwiftUI

struct OutfitCard: View {
    let outfit: Outfit
    var reason: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: GSpacing.sm) {
            // Outfit image placeholder
            ZStack {
                RoundedRectangle(cornerRadius: GShapes.cardRadius)
                    .fill(GColors.cardBackgroundLight)
                    .frame(height: 200)

                VStack(spacing: GSpacing.sm) {
                    Image(systemName: outfit.imageName)
                        .font(.system(size: 44))
                        .foregroundStyle(GColors.primaryLight)

                    // Items preview
                    HStack(spacing: GSpacing.xs) {
                        ForEach(outfit.items.prefix(4)) { item in
                            Image(systemName: item.imageName)
                                .font(.system(size: 14))
                                .foregroundStyle(GColors.textSecondary)
                                .padding(8)
                                .background(GColors.surfaceElevated)
                                .clipShape(Circle())
                        }
                    }
                }
            }

            HStack {
                VStack(alignment: .leading, spacing: GSpacing.xxs) {
                    Text(outfit.name)
                        .font(GFonts.headline)
                        .foregroundStyle(GColors.textPrimary)

                    Text(outfit.description)
                        .font(GFonts.caption)
                        .foregroundStyle(GColors.textSecondary)
                        .lineLimit(1)
                }

                Spacer()

                Image(systemName: outfit.isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(outfit.isFavorite ? GColors.scanError : GColors.textTertiary)
                    .font(.system(size: 20))
            }

            HStack(spacing: GSpacing.xs) {
                GBadge(text: outfit.occasion)
                GBadge(text: "\(outfit.items.count) items", color: GColors.textSecondary)

                if let reason {
                    Spacer()
                    Text(reason)
                        .font(GFonts.caption)
                        .foregroundStyle(GColors.primaryLight)
                        .lineLimit(1)
                }
            }
        }
        .padding(GSpacing.md)
        .background(GColors.cardBackground)
        .clipShape(GShapes.cardShape)
    }
}
