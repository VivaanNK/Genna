import SwiftUI

struct CategoryTabBar: View {
    @Binding var selected: ClothingCategory

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: GSpacing.xs) {
                ForEach(ClothingCategory.allCases) { category in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selected = category
                        }
                    } label: {
                        Text(category.rawValue)
                            .font(GFonts.callout)
                            .foregroundStyle(
                                selected == category
                                    ? Color.white
                                    : GColors.textSecondary
                            )
                            .padding(.horizontal, GSpacing.md)
                            .padding(.vertical, GSpacing.xs)
                            .background(
                                selected == category
                                    ? GColors.primary
                                    : GColors.cardBackground
                            )
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal, GSpacing.md)
        }
    }
}
