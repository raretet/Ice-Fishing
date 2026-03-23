import SwiftUI

struct CustomCheckbox: View {
    @Binding var isChecked: Bool
    let title: String
    
    var body: some View {
        Button(action: {
            isChecked.toggle()
        }) {
            HStack(spacing: 16) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isChecked ? AppTheme.primaryColor : Color.clear)
                        .frame(width: 28, height: 28)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(isChecked ? AppTheme.primaryColor : AppTheme.secondaryTextColor, lineWidth: 2)
                        )
                    
                    if isChecked {
                        Image(systemName: "checkmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(AppTheme.textColor)
                    }
                }
                
                Text(title)
                    .font(AppTheme.bodyFont)
                    .foregroundColor(AppTheme.textColor)
                    .multilineTextAlignment(.leading)
                
                Spacer()
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

