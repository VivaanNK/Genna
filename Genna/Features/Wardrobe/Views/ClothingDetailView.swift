import SwiftUI

struct ClothingDetailView: View {
    let item: ClothingItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: GSpacing.lg) {
                // Hero image
                ZStack {
                    RoundedRectangle(cornerRadius: GShapes.cardRadius)
                        .fill(GColors.cardBackgroundLight)
                        .frame(height: 300)

                    Image(systemName: item.imageName)
                        .font(.system(size: 72))
                        .foregroundStyle(GColors.primaryLight)
                }

                VStack(alignment: .leading, spacing: GSpacing.sm) {
                    // Name and brand
                    Text(item.name)
                        .font(GFonts.title)
                        .foregroundStyle(GColors.textPrimary)

                    if !item.brand.isEmpty {
                        Text(item.brand)
                            .font(GFonts.body)
                            .foregroundStyle(GColors.textSecondary)
                    }

                    // Details
                    HStack(spacing: GSpacing.md) {
                        if let price = item.price {
                            DetailChip(icon: "tag", text: "$\(price, specifier: "%.0f")")
                        }
                        if !item.color.isEmpty {
                            DetailChip(icon: "paintpalette", text: item.color)
                        }
                        DetailChip(icon: "folder", text: item.category.rawValue)
                    }

                    if item.isScanned {
                        HStack(spacing: GSpacing.xs) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(GColors.scanSuccess)
                            Text("Scanned from your closet")
                                .font(GFonts.callout)
                                .foregroundStyle(GColors.textSecondary)
                        }
                        .padding(.top, GSpacing.xs)
                    }
                }
                .padding(.horizontal, GSpacing.md)
            }
        }
        .background(GColors.background)
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct DetailChip: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: GSpacing.xxs) {
            Image(systemName: icon)
                .font(.system(size: 12))
            Text(text)
                .font(GFonts.caption)
        }
        .foregroundStyle(GColors.textSecondary)
        .padding(.horizontal, GSpacing.xs)
        .padding(.vertical, GSpacing.xxs)
        .background(GColors.cardBackground)
        .clipShape(Capsule())
    }
}
