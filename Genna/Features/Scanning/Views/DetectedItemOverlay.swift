import SwiftUI

struct DetectedItemOverlay: View {
    let scanResult: ScanResult
    let parentSize: CGSize

    private var borderColor: Color {
        switch scanResult.status {
        case .recognized: return GColors.scanSuccess
        case .needsBetterView: return GColors.scanError
        case .processing: return GColors.scanProcessing
        }
    }

    private var frame: CGRect {
        CGRect(
            x: scanResult.boundingBox.origin.x * parentSize.width,
            y: scanResult.boundingBox.origin.y * parentSize.height,
            width: scanResult.boundingBox.width * parentSize.width,
            height: scanResult.boundingBox.height * parentSize.height
        )
    }

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Bounding box
            RoundedRectangle(cornerRadius: 8)
                .stroke(borderColor, lineWidth: 2.5)
                .background(borderColor.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            // Label
            Text(scanResult.message)
                .font(GFonts.captionBold)
                .foregroundStyle(.white)
                .padding(.horizontal, GSpacing.xs)
                .padding(.vertical, GSpacing.xxs)
                .background(borderColor.opacity(0.9))
                .clipShape(RoundedRectangle(cornerRadius: 4))
                .offset(y: 28)
        }
        .frame(width: frame.width, height: frame.height)
        .position(x: frame.midX, y: frame.midY)
    }
}
