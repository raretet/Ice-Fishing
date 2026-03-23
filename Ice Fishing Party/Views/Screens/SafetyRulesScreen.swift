import SwiftUI

struct SafetyRulesScreen: View {
    @StateObject private var viewModel = SafetyViewModel()
    @EnvironmentObject var appStateManager: AppStateManager
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                Text("Safety & Rules")
                    .font(AppTheme.titleFont)
                    .foregroundColor(AppTheme.textColor)
                    .padding(.top, 40)
                
                Text("Please read and confirm all safety rules before proceeding")
                    .font(AppTheme.bodyFont)
                    .foregroundColor(AppTheme.secondaryTextColor)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                
                CustomCard {
                    VStack(alignment: .leading, spacing: 24) {
                        CustomCheckbox(isChecked: $viewModel.allTasksVoluntary, title: "All challenges are voluntary")
                        
                        CustomCheckbox(isChecked: $viewModel.canRefuseWithoutPenalty, title: "Players can refuse without penalty")
                        
                        CustomCheckbox(isChecked: $viewModel.smallIcePieces, title: "Only small ice pieces are used")
                        
                        CustomCheckbox(isChecked: $viewModel.maxThirtySeconds, title: "Maximum 30 seconds per ice challenge")
                        
                        CustomCheckbox(isChecked: $viewModel.entertainmentOnly, title: "This is for entertainment purposes only")
                    }
                }
                .padding(.horizontal, 20)
                
                CustomButton(
                    title: "I Understand & Agree",
                    icon: "checkmark.circle.fill",
                    action: {
                        appStateManager.safetyAccepted = true
                        appStateManager.navigate(to: .mainMenu)
                    },
                    style: .success,
                    isEnabled: viewModel.allChecked
                )
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
        .background(
            ZStack {
                Image("safety_background")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                AppTheme.backgroundColor
                    .opacity(0.5)
                    .ignoresSafeArea()
            }
        )
        .fixedTheme()
    }
}
