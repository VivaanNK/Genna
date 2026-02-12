import SwiftUI

struct OutfitDetailView: View {
    let outfit: Outfit

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: GSpacing.lg) {
                // Hero image
                ZStack {
                    RoundedRectangle(cornerRadius: GShapes.cardRadius)
                        .fill(GColors.cardBackgroundLight)
                        .frame(height: 280)

                    Image(systemName: outfit.imageName)
                        .font(.system(size: 64))
                        .foregroundStyle(GColors.primaryLight)
                }

                VStack(alignment: .leading, spacing: GSpacing.sm) {
                    Text(outfit.name)
                        .font(GFonts.largeTitle)
                        .foregroundStyle(GColors.textPrimary)

                    Text(outfit.description)
                        .font(GFonts.body)
                        .foregroundStyle(GColors.textSecondary)

                    HStack(spacing: GSpacing.xs) {
                        GBadge(text: outfit.occasion)
                        GBadge(text: "\(outfit.items.count) items", color: GColors.textSecondary)
                    }
                }
                .padding(.horizontal, GSpacing.md)

                // Items in this outfit
                VStack(alignment: .leading, spacing: GSpacing.sm) {
                    Text("Items in this outfit")
                        .font(GFonts.title2)
                        .foregroundStyle(GColors.textPrimary)
                        .padding(.horizontal, GSpacing.md)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: GSpacing.sm) {
                            ForEach(outfit.items) { item in
                                NavigationLink(destination: ClothingDetailView(item: item)) {
                                    ClothingItemCard(item: item)
                                        .frame(width: 150)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, GSpacing.md)
                    }
                }

                // Action buttons
                VStack(spacing: GSpacing.sm) {
                    GButton(title: "Try on", icon: "sparkles") {}
                    GButton(title: "Save to favorites", style: .secondary, icon: "heart") {}
                }
                .padding(.horizontal, GSpacing.md)
            }
            .padding(.bottom, GSpacing.xxl)
        }
        .background(GColors.background)
        .navigationTitle(outfit.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
