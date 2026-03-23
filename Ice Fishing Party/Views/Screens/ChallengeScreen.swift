import SwiftUI

struct ChallengeScreen: View {
    @StateObject private var viewModel: ChallengeViewModel
    @EnvironmentObject var appStateManager: AppStateManager
    
    init(appStateManager: AppStateManager) {
        _viewModel = StateObject(wrappedValue: ChallengeViewModel(appStateManager: appStateManager))
    }
    
    var body: some View {
        Group {
            if let challenge = viewModel.currentChallenge, let player = appStateManager.gameState.getCurrentPlayer() {
                ScrollView {
                    VStack(spacing: 30) {
                        VStack(spacing: 8) {
                            Text("Round \(appStateManager.gameState.currentRound) of \(appStateManager.gameState.totalRounds)")
                                .font(AppTheme.captionFont)
                                .foregroundColor(AppTheme.secondaryTextColor)
                                .padding(.top, 20)
                            
                            Text(player.name)
                                .font(AppTheme.titleFont)
                                .foregroundColor(AppTheme.textColor)
                        }
                        .padding(.top, 20)
                        
                        CustomCard {
                            VStack(spacing: 20) {
                                Text(challenge.title)
                                    .font(AppTheme.headingFont)
                                    .foregroundColor(AppTheme.textColor)
                                    .multilineTextAlignment(.center)
                                
                                Text(challenge.description)
                                    .font(AppTheme.bodyFont)
                                    .foregroundColor(AppTheme.secondaryTextColor)
                                    .multilineTextAlignment(.center)
                                
                                if challenge.requiresIce, let safetyNote = challenge.safetyNote {
                                    HStack(spacing: 8) {
                                        Image(systemName: "exclamationmark.triangle.fill")
                                            .foregroundColor(AppTheme.warningColor)
                                        
                                        Text(safetyNote)
                                            .font(AppTheme.captionFont)
                                            .foregroundColor(AppTheme.warningColor)
                                    }
                                    .padding()
                                    .background(AppTheme.warningColor.opacity(0.2))
                                    .cornerRadius(12)
                                }
                                
                                if viewModel.isExecuting {
                                    Text("\(viewModel.timeRemaining)")
                                        .font(.system(size: 72, weight: .bold, design: .rounded))
                                        .foregroundColor(AppTheme.iceColor)
                                } else {
                                    CustomButton(
                                        title: "Start Challenge",
                                        icon: "play.fill",
                                        action: {
                                            viewModel.startChallenge()
                                        },
                                        style: .ice
                                    )
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        
                        if viewModel.isExecuting {
                            VStack(spacing: 16) {
                                CustomButton(
                                    title: "Complete",
                                    icon: "checkmark.circle.fill",
                                    action: {
                                        viewModel.stopTimer()
                                        appStateManager.navigate(to: .result)
                                    },
                                    style: .success
                                )
                                
                                Button(action: {
                                    viewModel.stopTimer()
                                    appStateManager.navigate(to: .endGame)
                                }) {
                                    HStack {
                                        Image(systemName: "flag.fill")
                                        Text("End Game")
                                    }
                                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                                    .foregroundColor(AppTheme.secondaryTextColor)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 56)
                                    .background(AppTheme.secondaryBackgroundColor)
                                    .cornerRadius(16)
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                    }
                    .padding(.bottom, 40)
                }
                .background(
                    ZStack {
                        Image("challenge_background")
                            .resizable()
                            .scaledToFill()
                            .ignoresSafeArea()
                        
                        AppTheme.backgroundColor
                            .opacity(0.5)
                            .ignoresSafeArea()
                    }
                )
            }
        }
        .fixedTheme()
        .navigationBarBackButtonHidden(true)
        .onDisappear {
            viewModel.stopTimer()
        }
    }
}

