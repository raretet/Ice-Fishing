import Foundation
import SwiftUI
import Combine

class AppStateManager: ObservableObject {
    @Published var currentScreen: AppScreen = .splash
    @Published var gameState = GameState()
    @Published var settings = GameSettings() {
        didSet {
            subscribeToSettingsMutations()
            saveSettings()
        }
    }
    @Published var safetyAccepted = false
    
    private let settingsKey = "game_settings"
    private var settingsObserver: AnyCancellable?
    
    init() {
        if let data = UserDefaults.standard.data(forKey: settingsKey),
           let decoded = try? JSONDecoder().decode(GameSettings.self, from: data) {
            settings = decoded
        }
        subscribeToSettingsMutations()
    }
    
    enum AppScreen {
        case splash
        case mainMenu
        case safety
        case gameMode
        case players
        case iceLevel
        case challenge
        case result
        case leaderboard
        case endGame
        case settings
        case challengeLibrary
    }
    
    func navigate(to screen: AppScreen) {
        currentScreen = screen
    }
    
    private func saveSettings() {
        if let encoded = try? JSONEncoder().encode(settings) {
            UserDefaults.standard.set(encoded, forKey: settingsKey)
        }
    }
    
    private func subscribeToSettingsMutations() {
        settingsObserver?.cancel()
        settingsObserver = settings.objectWillChange.sink { [weak self] _ in
            DispatchQueue.main.async {
                self?.saveSettings()
            }
        }
    }
}

