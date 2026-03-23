import SwiftUI

struct GameModeSelectionScreen: View {
    @StateObject private var viewModel: GameModeViewModel
    @EnvironmentObject var appStateManager: AppStateManager
    
    init(appStateManager: AppStateManager) {
        _viewModel = StateObject(wrappedValue: GameModeViewModel(appStateManager: appStateManager))
    }
    
    var body: some View {
        ScrollView {
                VStack(spacing: 24) {
                    Text("Select Game Mode")
                        .font(AppTheme.titleFont)
                        .foregroundColor(AppTheme.textColor)
                        .padding(.top, 40)
                    
                    ForEach(GameMode.allCases, id: \.self) { mode in
                        CustomCard {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text(mode.rawValue)
                                        .font(AppTheme.headingFont)
                                        .foregroundColor(AppTheme.textColor)
                                    
                                    Spacer()
                                    
                                    if viewModel.selectedMode == mode {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundColor(AppTheme.successColor)
                                            .font(.system(size: 24))
                                    }
                                }
                                
                                Text(mode.description)
                                    .font(AppTheme.bodyFont)
                                    .foregroundColor(AppTheme.secondaryTextColor)
                            }
                        }
                        .padding(.horizontal, 20)
                        .onTapGesture {
                            viewModel.selectMode(mode)
                        }
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(viewModel.selectedMode == mode ? AppTheme.primaryColor : Color.clear, lineWidth: 3)
                        )
                    }
                    
                    CustomButton(
                        title: "Continue",
                        icon: "arrow.right.circle.fill",
                        action: viewModel.continueToPlayers,
                        isEnabled: viewModel.selectedMode != nil
                    )
                    .padding(.horizontal, 20)
                    
                    CustomButton(
                        title: "Back to Menu",
                        icon: "house.fill",
                        action: {
                            appStateManager.navigate(to: .mainMenu)
                        },
                        style: .secondary
                    )
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
        }
        .background(
            ZStack {
                Image("game_mode_background")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                AppTheme.backgroundColor
                    .opacity(0.5)
                    .ignoresSafeArea()
            }
        )
        .fixedTheme()
        .navigationBarBackButtonHidden(true)
    }
}

