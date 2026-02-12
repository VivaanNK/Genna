import SwiftUI

struct ProductCard: View {
    let item: ClothingItem

    var body: some View {
        VStack(alignment: .leading, spacing: GSpacing.xs) {
            // Product image
            ZStack {
                RoundedRectangle(cornerRadius: GShapes.cardRadius)
                    .fill(GColors.cardBackgroundLight)
                    .aspectRatio(0.85, contentMode: .fit)

                Image(systemName: item.imageName)
                    .font(.system(size: 32))
                    .foregroundStyle(GColors.primaryLight)
            }

            VStack(alignment: .leading, spacing: GSpacing.xxs) {
                Text(item.name)
                    .font(GFonts.callout)
                    .foregroundStyle(GColors.textPrimary)
                    .lineLimit(2)

                Text(item.brand)
                    .font(GFonts.caption)
                    .foregroundStyle(GColors.textSecondary)

                if let price = item.price {
                    Text("$\(price, specifier: "%.0f")")
                        .font(GFonts.headline)
                        .foregroundStyle(GColors.accent)
                }
            }

            Button {} label: {
                HStack(spacing: GSpacing.xxs) {
                    Image(systemName: "bag.badge.plus")
                        .font(.system(size: 12))
                    Text("Add to Cart")
                        .font(GFonts.captionBold)
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, GSpacing.xs)
                .background(GColors.primary)
                .clipShape(RoundedRectangle(cornerRadius: GShapes.badgeRadius))
            }
        }
        .padding(GSpacing.sm)
        .background(GColors.cardBackground)
        .clipShape(GShapes.cardShape)
    }
}
