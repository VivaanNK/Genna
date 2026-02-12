import SwiftUI

struct ShoppingView: View {
    @State private var viewModel = ShoppingViewModel()

    private let columns = [
        GridItem(.flexible(), spacing: GSpacing.md),
        GridItem(.flexible(), spacing: GSpacing.md)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: GSpacing.lg) {
                Text("Shopping")
                    .font(GFonts.largeTitle)
                    .foregroundStyle(GColors.textPrimary)

                Text("Picked for your style")
                    .font(GFonts.body)
                    .foregroundStyle(GColors.textSecondary)

                LazyVGrid(columns: columns, spacing: GSpacing.md) {
                    ForEach(viewModel.suggestedItems) { item in
                        ProductCard(item: item)
                    }
                }
            }
            .padding(.horizontal, GSpacing.md)
            .padding(.top, GSpacing.md)
        }
        .background(GColors.background)
        .navigationBarHidden(true)
        .onAppear {
            viewModel.loadData()
        }
    }
}
