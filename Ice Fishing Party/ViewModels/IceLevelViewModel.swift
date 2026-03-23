import Foundation
import SwiftUI
import Combine

class IceLevelViewModel: ObservableObject {
    @Published var selectedLevel: IceLevel = .frost
    @Published var selectedRounds: Int = 3
    @Published var appStateManager: AppStateManager
    
    var availableRounds: [Int] {
        let playerCount = appStateManager.gameState.players.count
        switch playerCount {
        case 2...3:
            return [3, 5, 7, 10]
        case 4...5:
            return [2, 3, 5, 7]
        case 6...7:
            return [2, 3, 5]
        default:
            return [2, 3, 5]
        }
    }
    
    init(appStateManager: AppStateManager) {
        self.appStateManager = appStateManager
        if let savedLevel = appStateManager.settings.extremeModeEnabled ? IceLevel.extreme : nil {
            selectedLevel = savedLevel
        } else {
            selectedLevel = appStateManager.gameState.iceLevel
        }
        // Set default rounds based on player count
        selectedRounds = appStateManager.gameState.calculateTotalRounds(playerCount: appStateManager.gameState.players.count)
    }
    
    func selectLevel(_ level: IceLevel) {
        if level == .extreme && !appStateManager.settings.extremeModeEnabled {
            return
        }
        selectedLevel = level
        appStateManager.gameState.iceLevel = level
    }
    
    func continueToChallenge() {
        appStateManager.gameState.availableChallenges = ChallengeLibrary.getChallenges(
            for: appStateManager.gameState.gameMode ?? .party,
            iceLevel: selectedLevel,
            includeIce: appStateManager.settings.iceChallengesEnabled
        )
        // Initialize rounds with selected value
        appStateManager.gameState.totalRounds = selectedRounds
        appStateManager.gameState.currentRound = 1
        appStateManager.gameState.challengesCompletedThisRound = 0
        appStateManager.navigate(to: .challenge)
    }
}

