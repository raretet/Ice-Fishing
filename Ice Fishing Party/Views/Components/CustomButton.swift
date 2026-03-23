import SwiftUI

struct CustomButton: View {
    let title: String
    let icon: String?
    let action: () -> Void
    var style: ButtonStyle = .primary
    var isEnabled: Bool = true
    
    enum ButtonStyle {
        case primary
        case secondary
        case danger
        case success
        case ice
        case warning
    }
    
    var backgroundColor: Color {
        switch style {
        case .primary:
            return AppTheme.primaryColor
        case .secondary:
            return AppTheme.secondaryBackgroundColor
        case .danger:
            return AppTheme.dangerColor
        case .success:
            return AppTheme.successColor
        case .ice:
            return AppTheme.iceColor
        case .warning:
            return AppTheme.warningColor
        }
    }
    
    var foregroundColor: Color {
        switch style {
        case .primary, .danger, .success, .ice, .warning:
            return AppTheme.textColor
        case .secondary:
            return AppTheme.textColor
        }
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .semibold))
                }
                Text(title)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(isEnabled ? backgroundColor : backgroundColor.opacity(0.5))
            .foregroundColor(isEnabled ? foregroundColor : foregroundColor.opacity(0.6))
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(style == .secondary ? AppTheme.primaryColor.opacity(0.5) : Color.clear, lineWidth: 2)
            )
        }
        .disabled(!isEnabled)
    }
}

