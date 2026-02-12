import SwiftUI

struct ProfileView: View {
    @Environment(AppState.self) private var appState
    @State private var viewModel = ProfileViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: GSpacing.xl) {
                // Avatar and name
                VStack(spacing: GSpacing.sm) {
                    ZStack {
                        Circle()
                            .fill(GColors.primaryGradient)
                            .frame(width: 80, height: 80)
                        Image(systemName: viewModel.user.avatarImageName)
                            .font(.system(size: 40))
                            .foregroundStyle(.white)
                    }

                    Text(viewModel.user.firstName)
                        .font(GFonts.title)
                        .foregroundStyle(GColors.textPrimary)

                    // Style preferences
                    HStack(spacing: GSpacing.xs) {
                        ForEach(viewModel.user.stylePreferences, id: \.self) { pref in
                            GBadge(text: pref, color: GColors.primary)
                        }
                    }
                }
                .padding(.top, GSpacing.lg)

                // Wardrobe stats
                GCard {
                    VStack(alignment: .leading, spacing: GSpacing.sm) {
                        HStack {
                            Text("Your Wardrobe")
                                .font(GFonts.headline)
                                .foregroundStyle(GColors.textPrimary)
                            Spacer()
                            Text("\(viewModel.totalItems) items")
                                .font(GFonts.callout)
                                .foregroundStyle(GColors.textSecondary)
                        }

                        ForEach(viewModel.wardrobeStats, id: \.category) { stat in
                            HStack {
                                Image(systemName: stat.category.iconName)
                                    .font(.system(size: 14))
                                    .foregroundStyle(GColors.primaryLight)
                                    .frame(width: 24)
                                Text(stat.category.rawValue)
                                    .font(GFonts.body)
                                    .foregroundStyle(GColors.textPrimary)
                                Spacer()
                                Text("\(stat.count)")
                                    .font(GFonts.callout)
                                    .foregroundStyle(GColors.textSecondary)
                            }
                        }
                    }
                }
                .padding(.horizontal, GSpacing.md)

                // Action buttons
                VStack(spacing: GSpacing.sm) {
                    NavigationLink(destination: WardrobeView()) {
                        HStack {
                            Image(systemName: "cabinet")
                                .font(.system(size: 18))
                            Text("Your Closet")
                                .font(GFonts.headline)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14))
                        }
                        .foregroundStyle(GColors.textPrimary)
                        .padding(GSpacing.md)
                        .background(GColors.cardBackground)
                        .clipShape(GShapes.cardShape)
                    }

                    Button {
                        appState.isShowingScanner = true
                    } label: {
                        HStack {
                            Image(systemName: "camera.viewfinder")
                                .font(.system(size: 18))
                            Text("Scan Closet")
                                .font(GFonts.headline)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14))
                        }
                        .foregroundStyle(.white)
                        .padding(GSpacing.md)
                        .background(GColors.primaryGradient)
                        .clipShape(GShapes.cardShape)
                    }
                }
                .padding(.horizontal, GSpacing.md)
            }
        }
        .background(GColors.background)
        .navigationBarHidden(true)
        .onAppear {
            viewModel.loadData(
                user: appState.currentUser,
                wardrobeService: appState.wardrobeService
            )
        }
    }
}
