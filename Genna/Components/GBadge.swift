import SwiftUI

struct GBadge: View {
    let text: String
    var color: Color = GColors.accent

    var body: some View {
        Text(text)
            .font(GFonts.captionBold)
            .foregroundStyle(.white)
            .padding(.horizontal, GSpacing.xs)
            .padding(.vertical, GSpacing.xxs)
            .background(color.opacity(0.2))
            .overlay(
                RoundedRectangle(cornerRadius: GShapes.badgeRadius)
                    .stroke(color, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: GShapes.badgeRadius))
    }
}
