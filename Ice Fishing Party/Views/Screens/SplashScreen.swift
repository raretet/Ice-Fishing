import SwiftUI

struct SplashScreen: View {
    @EnvironmentObject var appStateManager: AppStateManager
    
    var body: some View {
        BackgroundImageView(imageName: "loading_screen", overlayOpacity: 0.0)
            .fixedTheme()
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    if !appStateManager.safetyAccepted {
                        appStateManager.navigate(to: .safety)
                    } else {
                        appStateManager.navigate(to: .mainMenu)
                    }
                }
            }
    }
}

