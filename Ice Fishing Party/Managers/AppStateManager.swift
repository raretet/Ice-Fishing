import Foundation
import SwiftUI
import Combine

class AppStateManager: ObservableObject {
    @Published var currentScreen: AppScreen = .splash
    @Published var gameState = GameState()
    @Published var settings = GameSettings() {
        didSet {
            saveSettings()
        }
    }
    @Published var safetyAccepted = false
    
    private let settingsKey = "game_settings"
    
    init() {
        loadSettings()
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
    
    private func loadSettings() {
        if let data = UserDefaults.standard.data(forKey: settingsKey),
           let decoded = try? JSONDecoder().decode(GameSettings.self, from: data) {
            settings = decoded
        }
    }
}

