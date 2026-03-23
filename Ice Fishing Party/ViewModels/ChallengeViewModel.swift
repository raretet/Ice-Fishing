import Foundation
import SwiftUI
import Combine

class ChallengeViewModel: ObservableObject {
    @Published var currentChallenge: Challenge?
    @Published var timeRemaining: Int = 0
    @Published var timer: Timer?
    @Published var isExecuting = false
    @Published var appStateManager: AppStateManager
    
    init(appStateManager: AppStateManager) {
        self.appStateManager = appStateManager
        loadNextChallenge()
    }
    
    func loadNextChallenge() {
        if let challenge = appStateManager.gameState.getRandomChallenge() {
            currentChallenge = challenge
            timeRemaining = challenge.duration
            appStateManager.gameState.currentChallenge = challenge
            appStateManager.gameState.markChallengeUsed(challenge)
        }
    }
    
    func startChallenge() {
        isExecuting = true
        appStateManager.gameState.currentTurnStartTime = Date()
        startTimer()
    }
    
    func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            DispatchQueue.main.async {
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.timer?.invalidate()
                }
            }
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
    }
    
    deinit {
        timer?.invalidate()
    }
}

