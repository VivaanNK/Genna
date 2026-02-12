import SwiftUI

struct GCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(GSpacing.md)
            .background(GColors.cardBackground)
            .clipShape(GShapes.cardShape)
    }
}
