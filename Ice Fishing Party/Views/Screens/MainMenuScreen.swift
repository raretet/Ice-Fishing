import SwiftUI

struct MainMenuScreen: View {
    @EnvironmentObject var appStateManager: AppStateManager
    
    var body: some View {
        ScrollView {
                    VStack(spacing: 0) {
                        VStack(spacing: 20) {
                            Image("icon_snowflake_light")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .padding(.top, 40)
                            
                            Text("Ice Fishing")
                                .font(AppTheme.titleFont)
                                .foregroundColor(AppTheme.textColor)
                                .shadow(color: AppTheme.iceColor.opacity(0.5), radius: 10, x: 0, y: 5)
                            
                            Text("Party Game")
                                .font(AppTheme.captionFont)
                                .foregroundColor(AppTheme.secondaryTextColor)
                                .padding(.bottom, 10)
                        }
                        .padding(.bottom, 30)
                        
                        VStack(spacing: 24) {
                            MenuSection(title: "Game", icon: "gamecontroller.fill") {
                                MenuCardButton(
                                    title: "Start Party",
                                    subtitle: "Begin new game",
                                    icon: "play.circle.fill",
                                    gradientColors: [AppTheme.primaryColor, AppTheme.iceColor],
                                    action: {
                                        if appStateManager.safetyAccepted {
                                            appStateManager.navigate(to: .gameMode)
                                        } else {
                                            appStateManager.navigate(to: .safety)
                                        }
                                    }
                                )
                            }
                            
                            MenuSection(title: "Explore", icon: "magnifyingglass") {
                                VStack(spacing: 12) {
                                    MenuCardButton(
                                        title: "Challenge Library",
                                        subtitle: "View all challenges",
                                        icon: "book.fill",
                                        gradientColors: [AppTheme.secondaryBackgroundColor, AppTheme.cardBackgroundColor],
                                        action: {
                                            appStateManager.navigate(to: .challengeLibrary)
                                        }
                                    )
                                    
                                    MenuCardButton(
                                        title: "Ice Levels",
                                        subtitle: "Difficulty settings",
                                        icon: "snowflake",
                                        gradientColors: [AppTheme.iceColor.opacity(0.8), AppTheme.primaryColor.opacity(0.6)],
                                        action: {
                                            appStateManager.navigate(to: .iceLevel)
                                        }
                                    )
                                }
                            }
                            
                            MenuSection(title: "Players", icon: "person.2.fill") {
                                MenuCardButton(
                                    title: "Players",
                                    subtitle: "Manage players list",
                                    icon: "person.2.fill",
                                    gradientColors: [AppTheme.successColor.opacity(0.7), AppTheme.primaryColor.opacity(0.7)],
                                    action: {
                                        appStateManager.navigate(to: .players)
                                    }
                                )
                            }
                            
                            MenuSection(title: "Results", icon: "trophy.fill") {
                                MenuCardButton(
                                    title: "Leaderboard",
                                    subtitle: "View scores",
                                    icon: "trophy.fill",
                                    gradientColors: [AppTheme.warningColor.opacity(0.8), AppTheme.successColor.opacity(0.6)],
                                    action: {
                                        appStateManager.navigate(to: .leaderboard)
                                    }
                                )
                            }
                            
                            MenuSection(title: "Settings", icon: "gearshape.fill") {
                                VStack(spacing: 12) {
                                    MenuCardButton(
                                        title: "Settings",
                                        subtitle: "Game preferences",
                                        icon: "gearshape.fill",
                                        gradientColors: [AppTheme.secondaryBackgroundColor, AppTheme.cardBackgroundColor],
                                        action: {
                                            appStateManager.navigate(to: .settings)
                                        }
                                    )
                                    
                                    MenuCardButton(
                                        title: "Safety & Rules",
                                        subtitle: "Important guidelines",
                                        icon: "exclamationmark.shield.fill",
                                        gradientColors: [AppTheme.warningColor.opacity(0.7), AppTheme.dangerColor.opacity(0.5)],
                                        action: {
                                            appStateManager.navigate(to: .safety)
                                        }
                                    )
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
        }
        .background(
            ZStack {
                Image("main_menu_background")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                AppTheme.backgroundColor
                    .opacity(0.5)
                    .ignoresSafeArea()
            }
        )
        .fixedTheme()
    }
}

struct MenuSection<Content: View>: View {
    let title: String
    let icon: String
    let content: Content
    
    init(title: String, icon: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.icon = icon
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(AppTheme.primaryColor)
                Text(title)
                    .font(AppTheme.captionFont)
                    .foregroundColor(AppTheme.secondaryTextColor)
            }
            .padding(.horizontal, 4)
            
            content
        }
    }
}

struct MenuCardButton: View {
    let title: String
    let subtitle: String
    let icon: String
    let gradientColors: [Color]
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: gradientColors,
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 60, height: 60)
                        .shadow(color: gradientColors.first?.opacity(0.4) ?? Color.clear, radius: 8, x: 0, y: 4)
                    
                    Image(systemName: icon)
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(AppTheme.textColor)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(AppTheme.headingFont)
                        .foregroundColor(AppTheme.textColor)
                    
                    Text(subtitle)
                        .font(.system(size: 13, weight: .regular, design: .rounded))
                        .foregroundColor(AppTheme.secondaryTextColor)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(AppTheme.secondaryTextColor.opacity(0.6))
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(AppTheme.cardBackgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(
                                LinearGradient(
                                    colors: [gradientColors.first?.opacity(0.3) ?? Color.clear, Color.clear],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                ),
                                lineWidth: 1
                            )
                    )
            )
            .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
