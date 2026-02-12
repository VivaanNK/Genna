import SwiftUI

struct ScanningView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = ScanningViewModel()

    var body: some View {
        ZStack {
            // Layer 1: Camera preview or placeholder
            if viewModel.cameraService.permissionGranted {
                CameraPreviewView(session: viewModel.cameraService.session)
                    .ignoresSafeArea()
            } else {
                // Simulator / no-camera fallback
                ZStack {
                    GColors.background
                        .ignoresSafeArea()

                    VStack(spacing: GSpacing.md) {
                        Image(systemName: "camera.viewfinder")
                            .font(.system(size: 64))
                            .foregroundStyle(GColors.textTertiary)
                        Text("Camera Preview")
                            .font(GFonts.title2)
                            .foregroundStyle(GColors.textSecondary)
                        Text("Live camera feed appears here on device")
                            .font(GFonts.caption)
                            .foregroundStyle(GColors.textTertiary)
                    }
                }
            }

            // Layer 2: Detection overlays
            ScanOverlayView(scanResults: viewModel.scanResults)

            // Layer 3: AI avatar bubble (top-right)
            VStack {
                HStack {
                    Spacer()
                    AIAvatarBubble(message: viewModel.aiMessage)
                        .padding(.trailing, GSpacing.md)
                }
                .padding(.top, GSpacing.xxxl)

                Spacer()
            }

            // Layer 4: Bottom controls
            VStack {
                Spacer()

                // Scan status summary
                if !viewModel.scanResults.isEmpty {
                    HStack(spacing: GSpacing.sm) {
                        let recognized = viewModel.scanResults.filter { $0.status == .recognized }.count
                        let failed = viewModel.scanResults.filter { $0.status == .needsBetterView }.count

                        if recognized > 0 {
                            HStack(spacing: GSpacing.xxs) {
                                Circle()
                                    .fill(GColors.scanSuccess)
                                    .frame(width: 8, height: 8)
                                Text("\(recognized) found")
                                    .font(GFonts.captionBold)
                                    .foregroundStyle(GColors.scanSuccess)
                            }
                        }

                        if failed > 0 {
                            HStack(spacing: GSpacing.xxs) {
                                Circle()
                                    .fill(GColors.scanError)
                                    .frame(width: 8, height: 8)
                                Text("\(failed) unclear")
                                    .font(GFonts.captionBold)
                                    .foregroundStyle(GColors.scanError)
                            }
                        }
                    }
                    .padding(.horizontal, GSpacing.md)
                    .padding(.vertical, GSpacing.xs)
                    .background(GColors.cardBackground.opacity(0.8))
                    .clipShape(Capsule())
                    .padding(.bottom, GSpacing.sm)
                }

                ScanControlsView(
                    onFlip: { viewModel.flipCamera() },
                    onCapture: {},
                    onEndCall: {
                        viewModel.stopScanning()
                        dismiss()
                    }
                )
            }

            // Layer 5: Close button (top-left)
            VStack {
                HStack {
                    Button {
                        viewModel.stopScanning()
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 36, height: 36)
                            .background(GColors.surfaceElevated.opacity(0.7))
                            .clipShape(Circle())
                    }
                    .padding(.leading, GSpacing.md)
                    Spacer()
                }
                .padding(.top, GSpacing.xxxl)
                Spacer()
            }
        }
        .onAppear {
            viewModel.startScanning()
        }
        .onDisappear {
            viewModel.stopScanning()
        }
    }
}
