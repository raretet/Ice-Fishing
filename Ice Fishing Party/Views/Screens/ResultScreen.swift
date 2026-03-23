import SwiftUI

struct ResultScreen: View {
    @StateObject private var viewModel: ResultViewModel
    @EnvironmentObject var appStateManager: AppStateManager
    @State private var showingScorePopup = false
    @State private var scorePoints = 0
    
    init(appStateManager: AppStateManager) {
        _viewModel = StateObject(wrappedValue: ResultViewModel(appStateManager: appStateManager))
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                if let player = appStateManager.gameState.getCurrentPlayer() {
                    VStack(spacing: 8) {
                        Text("Round \(appStateManager.gameState.currentRound) of \(appStateManager.gameState.totalRounds)")
                            .font(AppTheme.captionFont)
                            .foregroundColor(AppTheme.secondaryTextColor)
                            .padding(.top, 20)
                        
                        Text(player.name)
                            .font(AppTheme.titleFont)
                            .foregroundColor(AppTheme.textColor)
                        
                        Text("Challenge Result")
                            .font(AppTheme.headingFont)
                            .foregroundColor(AppTheme.secondaryTextColor)
                    }
                    .padding(.top, 20)
                    
                    CustomCard {
                        VStack(spacing: 24) {
                            CustomButton(
                                title: "Completed",
                                icon: "checkmark.circle.fill",
                                action: {
                                    scorePoints = viewModel.markCompleted()
                                    showingScorePopup = true
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                        showingScorePopup = false
                                        viewModel.nextTurn()
                                    }
                                },
                                style: .success
                            )
                            
                            CustomButton(
                                title: "Not Completed",
                                icon: "xmark.circle.fill",
                                action: {
                                    viewModel.markFailed()
                                    viewModel.nextTurn()
                                },
                                style: .danger
                            )
                            
                            if appStateManager.settings.skipsAllowed,
                               appStateManager.gameState.gameMode?.allowsSkips != false {
                                CustomButton(
                                    title: "Skip",
                                    icon: "forward.fill",
                                    action: {
                                        viewModel.skip()
                                        viewModel.nextTurn()
                                    },
                                    style: .secondary
                                )
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
            .padding(.bottom, 40)
        }
        .overlay {
            if showingScorePopup {
                ScorePopupView(points: scorePoints, comboCount: appStateManager.gameState.comboCount)
                    .transition(.scale.combined(with: .opacity))
                    .zIndex(1000)
            }
        }
        .background(
            ZStack {
                Image("result_background")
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

struct ScorePopupView: View {
    let points: Int
    let comboCount: Int
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()
            
            CustomCard {
                VStack(spacing: 20) {
                    Text("Points Earned")
                        .font(AppTheme.headingFont)
                        .foregroundColor(AppTheme.textColor)
                    
                    Text("\(points)")
                        .font(.system(size: 64, weight: .bold, design: .rounded))
                        .foregroundColor(AppTheme.primaryColor)
                    
                    if comboCount > 1 {
                        Text("\(comboCount)x Combo Bonus!")
                            .font(AppTheme.bodyFont)
                            .foregroundColor(AppTheme.successColor)
                    }
                }
            }
            .padding(40)
        }
    }
}

