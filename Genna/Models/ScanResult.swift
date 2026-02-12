import Foundation
import CoreGraphics

enum ScanStatus: String, Codable {
    case recognized
    case needsBetterView
    case processing
}

struct ScanResult: Identifiable, Codable {
    let id: UUID
    var clothingItem: ClothingItem?
    var status: ScanStatus
    var boundingBox: CGRect
    var message: String

    init(
        id: UUID = UUID(),
        clothingItem: ClothingItem? = nil,
        status: ScanStatus = .processing,
        boundingBox: CGRect = .zero,
        message: String = ""
    ) {
        self.id = id
        self.clothingItem = clothingItem
        self.status = status
        self.boundingBox = boundingBox
        self.message = message
    }
}
