import Foundation
import SwiftUI
import Combine

class PlayersViewModel: ObservableObject {
    @Published var newPlayerName = ""
    @Published var selectedAvatar: AvatarType = .none
    @Published var selectedColor: PlayerColor = .blue
    @Published var appStateManager: AppStateManager
    
    init(appStateManager: AppStateManager) {
        self.appStateManager = appStateManager
    }
    
    func addPlayer() {
        guard !newPlayerName.isEmpty, appStateManager.gameState.players.count < 10 else { return }
        let player = Player(name: newPlayerName, avatar: selectedAvatar, color: selectedColor, turnOrder: appStateManager.gameState.players.count)
        appStateManager.gameState.addPlayer(player)
        newPlayerName = ""
        selectedAvatar = .none
        selectedColor = .blue
    }
    
    func removePlayer(_ player: Player) {
        appStateManager.gameState.removePlayer(player)
    }
    
    var players: [Player] {
        appStateManager.gameState.players
    }
    
    func continueToIceLevel() {
        guard players.count >= 2 else { return }
        appStateManager.navigate(to: .iceLevel)
    }
}

