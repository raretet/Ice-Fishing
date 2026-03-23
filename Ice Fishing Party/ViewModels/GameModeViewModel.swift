import Foundation
import SwiftUI
import Combine

class GameModeViewModel: ObservableObject {
    @Published var selectedMode: GameMode?
    @Published var appStateManager: AppStateManager
    
    init(appStateManager: AppStateManager) {
        self.appStateManager = appStateManager
    }
    
    func selectMode(_ mode: GameMode) {
        selectedMode = mode
        appStateManager.gameState.gameMode = mode
    }
    
    func continueToPlayers() {
        guard selectedMode != nil else { return }
        appStateManager.navigate(to: .players)
    }
}

