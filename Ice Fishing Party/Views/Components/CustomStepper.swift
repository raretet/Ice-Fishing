import SwiftUI

struct CustomStepper: View {
    let title: String
    @Binding var value: Int
    let range: ClosedRange<Int>
    let step: Int
    var suffix: String = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(AppTheme.bodyFont)
                .foregroundColor(AppTheme.textColor)
            
            HStack(spacing: 12) {
                Button(action: {
                    withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                        if value > range.lowerBound {
                            value = max(range.lowerBound, value - step)
                        }
                    }
                }) {
                    Image(systemName: "minus.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(value > range.lowerBound ? AppTheme.primaryColor : AppTheme.secondaryTextColor.opacity(0.5))
                }
                .disabled(value <= range.lowerBound)
                
                Spacer()
                
                Text("\(value)\(suffix)")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundColor(AppTheme.textColor)
                    .frame(minWidth: 60)
                
                Spacer()
                
                Button(action: {
                    withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                        if value < range.upperBound {
                            value = min(range.upperBound, value + step)
                        }
                    }
                }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(value < range.upperBound ? AppTheme.primaryColor : AppTheme.secondaryTextColor.opacity(0.5))
                }
                .disabled(value >= range.upperBound)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 12)
            .background(AppTheme.secondaryBackgroundColor)
            .cornerRadius(12)
        }
        .padding(.vertical, 8)
    }
}

