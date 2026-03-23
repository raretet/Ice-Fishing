import Foundation
import Combine

class GameState: ObservableObject {
    @Published var currentPlayerIndex: Int = 0
    @Published var players: [Player] = []
    @Published var currentChallenge: Challenge?
    @Published var gameMode: GameMode?
    @Published var iceLevel: IceLevel = .frost
    @Published var safetyAccepted: Bool = false
    @Published var availableChallenges: [Challenge] = []
    @Published var usedChallengeIds: Set<UUID> = []
    @Published var currentTurnStartTime: Date?
    @Published var comboCount: Int = 0
    @Published var currentRound: Int = 1
    @Published var totalRounds: Int = 3
    @Published var challengesCompletedThisRound: Int = 0
    
    func addPlayer(_ player: Player) {
        var newPlayer = player
        newPlayer.turnOrder = players.count
        players.append(newPlayer)
    }
    
    func removePlayer(_ player: Player) {
        players.removeAll { $0.id == player.id }
        updateTurnOrder()
    }
    
    func updateTurnOrder() {
        for index in players.indices {
            players[index].turnOrder = index
        }
    }
    
    func getCurrentPlayer() -> Player? {
        guard currentPlayerIndex < players.count else { return nil }
        return players[currentPlayerIndex]
    }
    
    func nextPlayer() {
        challengesCompletedThisRound += 1
        
        // Check if round is complete (all players have taken their turn)
        if challengesCompletedThisRound >= players.count {
            // Round complete, move to next round
            if currentRound >= totalRounds {
                // Game complete - all rounds finished
                return
            } else {
                currentRound += 1
                challengesCompletedThisRound = 0
                currentPlayerIndex = 0 // Start new round with first player
            }
        } else {
            // Move to next player in current round
            currentPlayerIndex = (currentPlayerIndex + 1) % players.count
        }
        comboCount = 0
    }
    
    func isGameComplete() -> Bool {
        return currentRound >= totalRounds && challengesCompletedThisRound >= players.count
    }
    
    func calculateTotalRounds(playerCount: Int) -> Int {
        // Default: 3 rounds, but can be adjusted based on player count
        // More players = fewer rounds per player, fewer players = more rounds
        switch playerCount {
        case 2...3:
            return 5
        case 4...5:
            return 3
        case 6...7:
            return 2
        default:
            return 3
        }
    }
    
    func getRandomChallenge() -> Challenge? {
        let available = availableChallenges.filter { !usedChallengeIds.contains($0.id) }
        if available.isEmpty {
            usedChallengeIds.removeAll()
            return availableChallenges.randomElement()
        }
        return available.randomElement()
    }
    
    func markChallengeUsed(_ challenge: Challenge) {
        usedChallengeIds.insert(challenge.id)
    }
    
    func reset() {
        currentPlayerIndex = 0
        currentChallenge = nil
        usedChallengeIds.removeAll()
        currentTurnStartTime = nil
        comboCount = 0
        currentRound = 1
        challengesCompletedThisRound = 0
        totalRounds = calculateTotalRounds(playerCount: players.count)
        for index in players.indices {
            players[index].score = 0
            players[index].completedChallenges = 0
            players[index].skippedChallenges = 0
        }
    }
}

