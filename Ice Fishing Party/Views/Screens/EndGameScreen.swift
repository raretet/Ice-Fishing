import SwiftUI

struct EndGameScreen: View {
    @EnvironmentObject var appStateManager: AppStateManager
    
    var sortedPlayers: [Player] {
        appStateManager.gameState.players.sorted { $0.score > $1.score }
    }
    
    var winner: Player? {
        sortedPlayers.first
    }
    
    var body: some View {
        ScrollView {
                VStack(spacing: 30) {
                    Text("Game Over!")
                        .font(AppTheme.titleFont)
                        .foregroundColor(AppTheme.textColor)
                        .padding(.top, 40)
                    
                    if let winner = winner {
                        CustomCard {
                            VStack(spacing: 20) {
                                HStack(spacing: 8) {
                                    Image("icon_trophy")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 32, height: 32)
                                    Text("Winner")
                                        .font(AppTheme.headingFont)
                                        .foregroundColor(AppTheme.warningColor)
                                    Image("icon_trophy")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 32, height: 32)
                                }
                                
                                PlayerAvatar(player: winner, size: 120)
                                
                                Text(winner.name)
                                    .font(AppTheme.titleFont)
                                    .foregroundColor(AppTheme.textColor)
                                
                                Text("\(winner.score) points")
                                    .font(AppTheme.headingFont)
                                    .foregroundColor(AppTheme.primaryColor)
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    Text("Final Scores")
                        .font(AppTheme.headingFont)
                        .foregroundColor(AppTheme.textColor)
                        .padding(.top, 20)
                    
                    ForEach(Array(sortedPlayers.enumerated()), id: \.element.id) { index, player in
                        CustomCard {
                            HStack {
                                Text("#\(index + 1)")
                                    .font(.system(size: 32, weight: .bold, design: .rounded))
                                    .foregroundColor(index == 0 ? AppTheme.warningColor : AppTheme.secondaryTextColor)
                                    .frame(width: 60)
                                
                                PlayerAvatar(player: player, size: 70)
                                
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(player.name)
                                        .font(AppTheme.headingFont)
                                        .foregroundColor(AppTheme.textColor)
                                    
                                    HStack(spacing: 16) {
                                        HStack(spacing: 4) {
                                            Image(systemName: "star.fill")
                                            Text("\(player.score)")
                                        }
                                        .font(AppTheme.bodyFont)
                                        .foregroundColor(AppTheme.primaryColor)
                                        
                                        HStack(spacing: 4) {
                                            Image(systemName: "checkmark.circle.fill")
                                            Text("\(player.completedChallenges)")
                                        }
                                        .font(AppTheme.captionFont)
                                        .foregroundColor(AppTheme.secondaryTextColor)
                                    }
                                }
                                
                                Spacer()
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    VStack(spacing: 16) {
                        CustomButton(
                            title: "Play Again",
                            icon: "arrow.clockwise.circle.fill",
                            action: {
                                appStateManager.gameState.reset()
                                appStateManager.navigate(to: .gameMode)
                            },
                            style: .primary
                        )
                        
                        CustomButton(
                            title: "Main Menu",
                            icon: "house.fill",
                            action: {
                                appStateManager.gameState.reset()
                                appStateManager.navigate(to: .mainMenu)
                            },
                            style: .secondary
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
        }
        .background(
            ZStack {
                Image("end_game_background")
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

