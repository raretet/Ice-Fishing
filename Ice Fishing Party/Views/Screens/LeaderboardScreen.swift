import SwiftUI

struct LeaderboardScreen: View {
    @EnvironmentObject var appStateManager: AppStateManager
    @StateObject private var leaderboardManager = LeaderboardManager.shared
    
    var sortedPlayers: [Player] {
        if leaderboardManager.allTimePlayers.isEmpty {
            // If no history, show current players
            return appStateManager.gameState.players.sorted { $0.score > $1.score }
        } else {
            // Show all-time leaderboard
            return leaderboardManager.allTimePlayers
        }
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Leaderboard")
                    .font(AppTheme.titleFont)
                    .foregroundColor(AppTheme.textColor)
                    .padding(.top, 40)
                
                if sortedPlayers.isEmpty {
                    VStack(spacing: 20) {
                        Text("No players yet")
                            .font(AppTheme.headingFont)
                            .foregroundColor(AppTheme.secondaryTextColor)
                            .padding(.top, 60)
                        
                        Text("Add players to start the game")
                            .font(AppTheme.bodyFont)
                            .foregroundColor(AppTheme.secondaryTextColor)
                    }
                } else {
                    VStack(spacing: 12) {
                        if !leaderboardManager.allTimePlayers.isEmpty {
                            Text("All-Time Leaderboard")
                                .font(AppTheme.captionFont)
                                .foregroundColor(AppTheme.secondaryTextColor)
                                .padding(.top, 8)
                        }
                        
                        LazyVStack(spacing: 16) {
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
                        }
                    }
                    .padding(.vertical, 10)
                    
                    if appStateManager.gameState.currentChallenge != nil {
                        HStack(spacing: 16) {
                            CustomButton(
                                title: "Continue Game",
                                icon: "play.fill",
                                action: {
                                    appStateManager.navigate(to: .challenge)
                                },
                                style: .primary
                            )
                            
                            CustomButton(
                                title: "End Game",
                                icon: "flag.fill",
                                action: {
                                    appStateManager.navigate(to: .endGame)
                                },
                                style: .danger
                            )
                        }
                        .padding(.horizontal, 20)
                    }
                }
                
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
                Image("leaderboard_background")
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

