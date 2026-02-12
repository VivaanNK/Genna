import SwiftUI

struct ClothingItemCard: View {
    let item: ClothingItem

    var body: some View {
        VStack(alignment: .leading, spacing: GSpacing.xs) {
            // Image placeholder
            ZStack {
                RoundedRectangle(cornerRadius: GShapes.cardRadius)
                    .fill(GColors.cardBackgroundLight)
                    .aspectRatio(1, contentMode: .fit)

                Image(systemName: item.imageName)
                    .font(.system(size: 36))
                    .foregroundStyle(GColors.textSecondary)
            }

            VStack(alignment: .leading, spacing: GSpacing.xxs) {
                Text(item.name)
                    .font(GFonts.callout)
                    .foregroundStyle(GColors.textPrimary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                if let price = item.price {
                    Text("$\(price, specifier: "%.0f")")
                        .font(GFonts.caption)
                        .foregroundStyle(GColors.textSecondary)
                }

                if item.isScanned {
                    GBadge(text: "Scanned", color: GColors.accent)
                }
            }
        }
        .padding(GSpacing.sm)
        .background(GColors.cardBackground)
        .clipShape(GShapes.cardShape)
    }
}
