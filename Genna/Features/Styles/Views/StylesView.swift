import SwiftUI

struct StylesView: View {
    @Environment(AppState.self) private var appState
    @State private var viewModel = StylesViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: GSpacing.lg) {
                Text("Your Styles")
                    .font(GFonts.largeTitle)
                    .foregroundStyle(GColors.textPrimary)
                    .padding(.horizontal, GSpacing.md)

                if !viewModel.recommendations.isEmpty {
                    Text("Recommended for you")
                        .font(GFonts.title2)
                        .foregroundStyle(GColors.textSecondary)
                        .padding(.horizontal, GSpacing.md)
                }

                ForEach(viewModel.recommendations) { rec in
                    NavigationLink(destination: OutfitDetailView(outfit: rec.outfit)) {
                        OutfitCard(outfit: rec.outfit, reason: rec.reason)
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, GSpacing.md)
                }
            }
            .padding(.top, GSpacing.md)
        }
        .background(GColors.background)
        .navigationBarHidden(true)
        .onAppear {
            viewModel.loadData(from: appState.outfitService)
        }
    }
}
