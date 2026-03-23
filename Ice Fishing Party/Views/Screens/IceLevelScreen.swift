import SwiftUI

struct IceLevelScreen: View {
    @StateObject private var viewModel: IceLevelViewModel
    @EnvironmentObject var appStateManager: AppStateManager
    
    init(appStateManager: AppStateManager) {
        _viewModel = StateObject(wrappedValue: IceLevelViewModel(appStateManager: appStateManager))
    }
    
    var body: some View {
        ScrollView {
                VStack(spacing: 24) {
                    Text("Select Ice Level")
                        .font(AppTheme.titleFont)
                        .foregroundColor(AppTheme.textColor)
                        .padding(.top, 40)
                    
                    CustomCard {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Ice Level")
                                .font(AppTheme.headingFont)
                                .foregroundColor(AppTheme.textColor)
                                .padding(.bottom, 8)
                            
                            ForEach(IceLevel.allCases.filter { level in
                                if level == .extreme {
                                    return appStateManager.settings.extremeModeEnabled
                                }
                                return true
                            }, id: \.self) { level in
                                Button(action: {
                                    viewModel.selectLevel(level)
                                }) {
                                    HStack {
                                        Image(level.iconName)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 40, height: 40)
                                        
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(level.displayName)
                                                .font(AppTheme.headingFont)
                                                .foregroundColor(AppTheme.textColor)
                                            
                                            Text(level.description)
                                                .font(AppTheme.bodyFont)
                                                .foregroundColor(AppTheme.secondaryTextColor)
                                        }
                                        
                                        Spacer()
                                        
                                        if viewModel.selectedLevel == level {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundColor(AppTheme.successColor)
                                                .font(.system(size: 24))
                                        }
                                    }
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.horizontal, 20)
                    
                    CustomCard {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Number of Rounds")
                                .font(AppTheme.headingFont)
                                .foregroundColor(AppTheme.textColor)
                                .padding(.bottom, 8)
                            
                            Text("Selected: \(viewModel.selectedRounds) rounds")
                                .font(AppTheme.bodyFont)
                                .foregroundColor(AppTheme.secondaryTextColor)
                            
                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 70), spacing: 12)], spacing: 12) {
                                ForEach(viewModel.availableRounds, id: \.self) { rounds in
                                    Button(action: {
                                        viewModel.selectedRounds = rounds
                                    }) {
                                        Text("\(rounds)")
                                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                                            .foregroundColor(viewModel.selectedRounds == rounds ? AppTheme.textColor : AppTheme.secondaryTextColor)
                                            .frame(maxWidth: .infinity)
                                            .padding(.vertical, 12)
                                            .background(viewModel.selectedRounds == rounds ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
                                            .cornerRadius(12)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(viewModel.selectedRounds == rounds ? AppTheme.primaryColor : Color.clear, lineWidth: 2)
                                            )
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.horizontal, 20)
                    
                    CustomButton(
                        title: "Start Game",
                        icon: "play.fill",
                        action: viewModel.continueToChallenge,
                        style: .ice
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
                Image("ice_level_background")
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

