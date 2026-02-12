import SwiftUI

struct WardrobeView: View {
    @Environment(AppState.self) private var appState
    @State private var viewModel = WardrobeViewModel()

    private let columns = [
        GridItem(.flexible(), spacing: GSpacing.md),
        GridItem(.flexible(), spacing: GSpacing.md)
    ]

    var body: some View {
        VStack(spacing: GSpacing.md) {
            // Category tabs
            CategoryTabBar(selected: $viewModel.selectedCategory)

            // Item count
            HStack {
                Text("\(viewModel.filteredItems.count) items")
                    .font(GFonts.caption)
                    .foregroundStyle(GColors.textTertiary)
                Spacer()
            }
            .padding(.horizontal, GSpacing.md)

            // Clothing grid
            ScrollView {
                LazyVGrid(columns: columns, spacing: GSpacing.md) {
                    ForEach(viewModel.filteredItems) { item in
                        NavigationLink(destination: ClothingDetailView(item: item)) {
                            ClothingItemCard(item: item)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, GSpacing.md)
            }
        }
        .background(GColors.background)
        .navigationTitle("Your Closet")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            viewModel.loadItems(from: appState.wardrobeService)
        }
    }
}
