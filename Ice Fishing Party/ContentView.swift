import SwiftUI

struct ContentView: View {
    @StateObject private var appStateManager = AppStateManager()
    
    var body: some View {
        Group {
            switch appStateManager.currentScreen {
            case .splash:
                SplashScreen()
                    .environmentObject(appStateManager)
            case .mainMenu:
                MainMenuScreen()
                    .environmentObject(appStateManager)
            case .safety:
                SafetyRulesScreen()
                    .environmentObject(appStateManager)
            case .gameMode:
                GameModeSelectionScreen(appStateManager: appStateManager)
                    .environmentObject(appStateManager)
            case .players:
                PlayersScreen(appStateManager: appStateManager)
                    .environmentObject(appStateManager)
            case .iceLevel:
                IceLevelScreen(appStateManager: appStateManager)
                    .environmentObject(appStateManager)
            case .challenge:
                ChallengeScreen(appStateManager: appStateManager)
                    .environmentObject(appStateManager)
            case .result:
                ResultScreen(appStateManager: appStateManager)
                    .environmentObject(appStateManager)
            case .leaderboard:
                LeaderboardScreen()
                    .environmentObject(appStateManager)
            case .endGame:
                EndGameScreen()
                    .environmentObject(appStateManager)
            case .settings:
                SettingsScreen(settings: appStateManager.settings)
                    .environmentObject(appStateManager)
            case .challengeLibrary:
                ChallengeLibraryScreen()
                    .environmentObject(appStateManager)
            }
        }
        .fixedTheme()
    }
}
