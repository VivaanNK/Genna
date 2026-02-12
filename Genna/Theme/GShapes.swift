import SwiftUI

enum GShapes {
    static let cardRadius: CGFloat = 16
    static let buttonRadius: CGFloat = 12
    static let badgeRadius: CGFloat = 8
    static let avatarRadius: CGFloat = 24
    static let inputRadius: CGFloat = 12

    static let cardShape = RoundedRectangle(cornerRadius: cardRadius, style: .continuous)
    static let buttonShape = RoundedRectangle(cornerRadius: buttonRadius, style: .continuous)
}
