import SwiftUI

struct ScanControlsView: View {
    let onFlip: () -> Void
    let onCapture: () -> Void
    let onEndCall: () -> Void

    var body: some View {
        HStack(spacing: GSpacing.xxxl) {
            // Flip camera
            Button(action: onFlip) {
                Image(systemName: "arrow.triangle.2.circlepath.camera")
                    .font(.system(size: 22))
                    .foregroundStyle(.white)
                    .frame(width: 52, height: 52)
                    .background(GColors.surfaceElevated.opacity(0.7))
                    .clipShape(Circle())
            }

            // Capture / Scan
            Button(action: onCapture) {
                ZStack {
                    Circle()
                        .stroke(.white, lineWidth: 4)
                        .frame(width: 72, height: 72)
                    Circle()
                        .fill(.white)
                        .frame(width: 60, height: 60)
                    Image(systemName: "viewfinder")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(GColors.background)
                }
            }

            // End call
            Button(action: onEndCall) {
                Image(systemName: "phone.down.fill")
                    .font(.system(size: 22))
                    .foregroundStyle(.white)
                    .frame(width: 52, height: 52)
                    .background(GColors.scanError)
                    .clipShape(Circle())
            }
        }
        .padding(.bottom, GSpacing.xxl)
    }
}
