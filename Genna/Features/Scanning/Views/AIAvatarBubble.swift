import SwiftUI

struct AIAvatarBubble: View {
    let message: String

    var body: some View {
        HStack(alignment: .top, spacing: GSpacing.xs) {
            // Speech bubble
            Text(message)
                .font(GFonts.callout)
                .foregroundStyle(.white)
                .padding(.horizontal, GSpacing.sm)
                .padding(.vertical, GSpacing.xs)
                .background(GColors.cardBackground.opacity(0.9))
                .clipShape(RoundedRectangle(cornerRadius: GShapes.buttonRadius))
                .frame(maxWidth: 200, alignment: .trailing)

            // Avatar
            ZStack {
                Circle()
                    .fill(GColors.primaryGradient)
                    .frame(width: 44, height: 44)
                Text("G")
                    .font(GFonts.title2)
                    .foregroundStyle(.white)
            }
            .shadow(color: GColors.primary.opacity(0.4), radius: 8, y: 2)
        }
    }
}
