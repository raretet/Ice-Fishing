import SwiftUI

struct CustomToggle: View {
    let title: String
    @Binding var isOn: Bool
    var isDisabled: Bool = false
    
    var body: some View {
        Button(action: {
            if !isDisabled {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    isOn.toggle()
                }
            }
        }) {
            HStack(spacing: 16) {
                Text(title)
                    .font(AppTheme.bodyFont)
                    .foregroundColor(isDisabled ? AppTheme.secondaryTextColor.opacity(0.6) : AppTheme.textColor)
                
                Spacer()
                
                ZStack(alignment: isOn ? .trailing : .leading) {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(isOn ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
                        .frame(width: 50, height: 30)
                    
                    Circle()
                        .fill(AppTheme.textColor)
                        .frame(width: 24, height: 24)
                        .padding(3)
                }
                .opacity(isDisabled ? 0.5 : 1.0)
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(isDisabled)
    }
}

