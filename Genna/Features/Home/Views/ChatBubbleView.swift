import SwiftUI

struct ChatBubbleView: View {
    let messages: [ChatMessage]

    var body: some View {
        GCard {
            HStack(alignment: .top, spacing: GSpacing.sm) {
                // Genna avatar
                ZStack {
                    Circle()
                        .fill(GColors.primaryGradient)
                        .frame(width: 36, height: 36)
                    Text("G")
                        .font(GFonts.headline)
                        .foregroundStyle(.white)
                }

                VStack(alignment: .leading, spacing: GSpacing.xxs) {
                    Text("Genna")
                        .font(GFonts.captionBold)
                        .foregroundStyle(GColors.primaryLight)

                    if let lastMessage = messages.last(where: { $0.sender == .genna }) {
                        Text(lastMessage.text)
                            .font(GFonts.body)
                            .foregroundStyle(GColors.textPrimary)
                    }
                }

                Spacer()
            }
        }
    }
}
