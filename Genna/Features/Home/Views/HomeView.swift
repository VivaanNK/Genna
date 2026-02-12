import SwiftUI

struct HomeView: View {
    @Environment(AppState.self) private var appState
    @State private var viewModel = HomeViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: GSpacing.lg) {
                // Greeting + Scan button
                GreetingHeaderView(
                    greeting: viewModel.greeting,
                    onScanTapped: { appState.isShowingScanner = true }
                )

                // Genna chat bubble
                ChatBubbleView(messages: appState.chatService.messages)

                // Reply input
                HStack(spacing: GSpacing.xs) {
                    TextField("Reply to Genna...", text: $viewModel.replyText)
                        .font(GFonts.body)
                        .padding(GSpacing.sm)
                        .background(GColors.cardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: GShapes.inputRadius))
                        .foregroundStyle(GColors.textPrimary)

                    Button {
                        viewModel.sendReply(via: appState.chatService)
                    } label: {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 32))
                            .foregroundStyle(GColors.primary)
                    }
                }

                // Recommended outfits
                VStack(alignment: .leading, spacing: GSpacing.sm) {
                    Text("Recommended for you")
                        .font(GFonts.title2)
                        .foregroundStyle(GColors.textPrimary)

                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHStack(spacing: GSpacing.md) {
                            ForEach(viewModel.recommendations) { rec in
                                RecommendedOutfitCard(recommendation: rec)
                            }
                        }
                    }
                }

                // Bottom info widget
                BottomInfoWidget(
                    event: viewModel.upcomingEvent,
                    weather: viewModel.weather
                )
            }
            .padding(.horizontal, GSpacing.md)
            .padding(.top, GSpacing.md)
        }
        .background(GColors.background)
        .navigationBarHidden(true)
        .onAppear {
            viewModel.loadData(user: appState.currentUser)
        }
    }
}
