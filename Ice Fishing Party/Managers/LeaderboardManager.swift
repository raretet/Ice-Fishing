import Foundation
import Combine

class LeaderboardManager: ObservableObject {
    static let shared = LeaderboardManager()
    
    @Published var allTimePlayers: [Player] = []
    
    private let storageKey = "leaderboard_all_time_players"
    
    private init() {
        loadLeaderboard()
    }
    
    func saveGameResults(_ players: [Player]) {
        for player in players {
            // Find existing player by name (or create new entry)
            if let existingIndex = allTimePlayers.firstIndex(where: { $0.name == player.name }) {
                // Update existing player: add score, update stats
                var existingPlayer = allTimePlayers[existingIndex]
                existingPlayer.score += player.score
                existingPlayer.completedChallenges += player.completedChallenges
                existingPlayer.skippedChallenges += player.skippedChallenges
                allTimePlayers[existingIndex] = existingPlayer
            } else {
                // Add new player
                var newPlayer = player
                allTimePlayers.append(newPlayer)
            }
        }
        
        // Sort by total score
        allTimePlayers.sort { $0.score > $1.score }
        
        saveLeaderboard()
    }
    
    func clearLeaderboard() {
        allTimePlayers.removeAll()
        saveLeaderboard()
    }
    
    private func loadLeaderboard() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else {
            allTimePlayers = []
            return
        }
        
        do {
            let decoder = JSONDecoder()
            allTimePlayers = try decoder.decode([Player].self, from: data)
            // Sort by score
            allTimePlayers.sort { $0.score > $1.score }
        } catch {
            print("Error loading leaderboard: \(error)")
            allTimePlayers = []
        }
    }
    
    private func saveLeaderboard() {
        do {
            let encoder = JSONEncoder()
            let data = try encoder.encode(allTimePlayers)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("Error saving leaderboard: \(error)")
        }
    }
}
