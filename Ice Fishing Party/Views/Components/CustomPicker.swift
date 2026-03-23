import SwiftUI

struct CustomPicker<T: Hashable & CaseIterable>: View where T.AllCases.Element: RawRepresentable, T.AllCases.Element.RawValue == String {
    @Binding var selection: T
    let title: String
    let options: [T]
    var iconForOption: ((T) -> String)? = nil
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(AppTheme.bodyFont)
                .foregroundColor(AppTheme.textColor)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(options, id: \.self) { option in
                        Button(action: {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                selection = option
                            }
                        }) {
                            HStack(spacing: 8) {
                                if let iconName = iconForOption?(option) {
                                    Image(iconName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)
                                }
                                
                                if let rawValue = option as? (any RawRepresentable),
                                   let stringValue = rawValue.rawValue as? String {
                                    Text(stringValue)
                                        .font(.system(size: 14, weight: .medium, design: .rounded))
                                } else {
                                    Text("\(String(describing: option))")
                                        .font(.system(size: 14, weight: .medium, design: .rounded))
                                }
                            }
                            .foregroundColor(selection == option ? AppTheme.textColor : AppTheme.secondaryTextColor)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(selection == option ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(selection == option ? AppTheme.primaryColor : Color.clear, lineWidth: 2)
                            )
                        }
                    }
                }
            }
        }
        .padding(.vertical, 8)
    }
}

