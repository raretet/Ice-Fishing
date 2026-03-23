import SwiftUI

struct AppTheme {
    static let backgroundColor = Color(red: 0.05, green: 0.1, blue: 0.2)
    static let secondaryBackgroundColor = Color(red: 0.1, green: 0.15, blue: 0.25)
    static let cardBackgroundColor = Color(red: 0.15, green: 0.2, blue: 0.3)
    static let primaryColor = Color(red: 0.3, green: 0.7, blue: 1.0)
    static let iceColor = Color(red: 0.6, green: 0.9, blue: 1.0)
    static let textColor = Color.white
    static let secondaryTextColor = Color(white: 0.8)
    static let accentColor = Color(red: 0.2, green: 0.8, blue: 0.9)
    static let dangerColor = Color(red: 1.0, green: 0.3, blue: 0.3)
    static let successColor = Color(red: 0.2, green: 0.9, blue: 0.4)
    static let warningColor = Color(red: 1.0, green: 0.7, blue: 0.2)
    
    static let titleFont = Font.system(size: 32, weight: .bold, design: .rounded)
    static let headingFont = Font.system(size: 24, weight: .semibold, design: .rounded)
    static let bodyFont = Font.system(size: 16, weight: .regular, design: .rounded)
    static let captionFont = Font.system(size: 14, weight: .medium, design: .rounded)
}

struct ThemeModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .preferredColorScheme(.dark)
    }
}

extension View {
    func fixedTheme() -> some View {
        self.modifier(ThemeModifier())
    }
}

