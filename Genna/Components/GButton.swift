import SwiftUI

enum GButtonStyle {
    case primary
    case secondary
    case ghost
}

struct GButton: View {
    let title: String
    var style: GButtonStyle = .primary
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: GSpacing.xs) {
                if let icon {
                    Image(systemName: icon)
                }
                Text(title)
                    .font(GFonts.headline)
            }
            .padding(.horizontal, GSpacing.lg)
            .padding(.vertical, GSpacing.sm)
            .frame(maxWidth: style == .primary ? .infinity : nil)
            .foregroundStyle(foregroundColor)
            .background(backgroundColor)
            .clipShape(GShapes.buttonShape)
            .overlay(
                GShapes.buttonShape
                    .stroke(borderColor, lineWidth: style == .secondary ? 1 : 0)
            )
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary: return .white
        case .secondary: return GColors.primary
        case .ghost: return GColors.textSecondary
        }
    }

    private var backgroundColor: Color {
        switch style {
        case .primary: return GColors.primary
        case .secondary: return .clear
        case .ghost: return .clear
        }
    }

    private var borderColor: Color {
        switch style {
        case .secondary: return GColors.primary
        default: return .clear
        }
    }
}
