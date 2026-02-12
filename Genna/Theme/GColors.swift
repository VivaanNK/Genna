import SwiftUI

enum GColors {
    // MARK: - Backgrounds
    static let background = Color(hex: "0D0D0D")
    static let cardBackground = Color(hex: "1A1A2E")
    static let cardBackgroundLight = Color(hex: "242440")
    static let surfaceElevated = Color(hex: "2A2A4A")

    // MARK: - Primary / Accent
    static let primary = Color(hex: "7C5CFC")
    static let primaryLight = Color(hex: "A78BFA")
    static let accent = Color(hex: "06D6A0")

    // MARK: - Semantic
    static let scanSuccess = Color(hex: "06D6A0")
    static let scanError = Color(hex: "EF476F")
    static let scanProcessing = Color(hex: "FFD166")
    static let warning = Color(hex: "FFD166")

    // MARK: - Text
    static let textPrimary = Color.white
    static let textSecondary = Color(hex: "A0A0B2")
    static let textTertiary = Color(hex: "6B6B80")

    // MARK: - Tab Bar
    static let tabBarBackground = Color(hex: "111122")
    static let tabBarActive = Color(hex: "7C5CFC")
    static let tabBarInactive = Color(hex: "6B6B80")

    // MARK: - Gradients
    static let cardGradient = LinearGradient(
        colors: [Color(hex: "1A1A2E"), Color(hex: "16213E")],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let primaryGradient = LinearGradient(
        colors: [Color(hex: "7C5CFC"), Color(hex: "A78BFA")],
        startPoint: .leading,
        endPoint: .trailing
    )
}
