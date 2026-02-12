import SwiftUI

struct ScanOverlayView: View {
    let scanResults: [ScanResult]

    var body: some View {
        GeometryReader { geometry in
            ForEach(scanResults) { result in
                DetectedItemOverlay(
                    scanResult: result,
                    parentSize: geometry.size
                )
            }
        }
    }
}
