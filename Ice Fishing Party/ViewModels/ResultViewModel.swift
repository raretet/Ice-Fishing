import Foundation
import SwiftUI
import Combine

class ResultViewModel: ObservableObject {
    @Published var appStateManager: AppStateManager
    
    init(appStateManager: AppStateManager) {
        self.appStateManager = appStateManager
    }
    
    func markCompleted() -> Int {
        guard let challenge = appStateManager.gameState.currentChallenge,
              let player = appStateManager.gameState.getCurrentPlayer() else { return 0 }
        
        var points = challenge.points
        appStateManager.gameState.comboCount += 1
        
        if appStateManager.gameState.comboCount > 1 && appStateManager.settings.allowIceCombos {
            let comboMultiplier = 1.0 + (Double(appStateManager.gameState.comboCount - 1) * 0.1)
            points = Int(Double(points) * comboMultiplier)
        }
        
        if let index = appStateManager.gameState.players.firstIndex(where: { $0.id == player.id }) {
            appStateManager.gameState.players[index].score += points
            appStateManager.gameState.players[index].completedChallenges += 1
        }
        
        return points
    }
    
    func markFailed() {
        guard let player = appStateManager.gameState.getCurrentPlayer() else { return }
        
        if let index = appStateManager.gameState.players.firstIndex(where: { $0.id == player.id }) {
            appStateManager.gameState.players[index].skippedChallenges += 1
            appStateManager.gameState.comboCount = 0
        }
    }
    
    func skip() {
        guard appStateManager.settings.skipsAllowed,
              appStateManager.gameState.gameMode?.allowsSkips != false else { return }
        
        markFailed()
    }
    
    func nextTurn() {
        if appStateManager.gameState.players.isEmpty {
            appStateManager.navigate(to: .mainMenu)
            return
        }
        
        // Check if this was the last player's turn in the last round
        let isLastRound = appStateManager.gameState.currentRound == appStateManager.gameState.totalRounds
        let willCompleteRound = appStateManager.gameState.challengesCompletedThisRound >= appStateManager.gameState.players.count - 1
        
        appStateManager.gameState.nextPlayer()
        
        // If we just finished the last round, game is complete
        if isLastRound && willCompleteRound {
            // Save game results to leaderboard
            LeaderboardManager.shared.saveGameResults(appStateManager.gameState.players)
            appStateManager.navigate(to: .endGame)
        } else {
            appStateManager.navigate(to: .challenge)
        }
    }
}

