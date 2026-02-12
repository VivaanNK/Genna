import SwiftUI

@Observable
final class ScanningViewModel {
    var scanResults: [ScanResult] = []
    var aiMessage = "Let me see what you've got..."
    var isScanning = false
    let cameraService = CameraService()

    func startScanning() {
        cameraService.checkPermissions()
        cameraService.startSession()
        isScanning = true
        simulateScanSequence()
    }

    func stopScanning() {
        cameraService.stopSession()
        isScanning = false
    }

    func flipCamera() {
        cameraService.flipCamera()
    }

    private func simulateScanSequence() {
        let mockResults = MockDataService.sampleScanResults
        Task { @MainActor in
            for (index, result) in mockResults.enumerated() {
                try? await Task.sleep(for: .seconds(Double(index) * 1.5 + 1.5))
                guard isScanning else { return }
                withAnimation(.spring(duration: 0.4)) {
                    scanResults.append(result)
                }
                switch result.status {
                case .recognized:
                    aiMessage = "Found: \(result.message)"
                case .needsBetterView:
                    aiMessage = "Hmm, I need a better look at that one..."
                case .processing:
                    aiMessage = "Analyzing..."
                }
            }
            if isScanning {
                try? await Task.sleep(for: .seconds(2))
                aiMessage = "Great! I've scanned 2 items. Want me to keep going?"
            }
        }
    }
}
