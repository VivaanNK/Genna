import SwiftUI

struct GreetingHeaderView: View {
    let greeting: String
    let onScanTapped: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: GSpacing.xxs) {
                Text(greeting)
                    .font(GFonts.largeTitle)
                    .foregroundStyle(GColors.textPrimary)
                Text("What are we wearing today?")
                    .font(GFonts.body)
                    .foregroundStyle(GColors.textSecondary)
            }

            Spacer()

            Button(action: onScanTapped) {
                VStack(spacing: GSpacing.xxs) {
                    Image(systemName: "camera.viewfinder")
                        .font(.system(size: 24))
                    Text("Scan")
                        .font(GFonts.captionBold)
                }
                .foregroundStyle(GColors.primary)
                .padding(GSpacing.sm)
                .background(GColors.primary.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: GShapes.buttonRadius))
            }
        }
    }
}
