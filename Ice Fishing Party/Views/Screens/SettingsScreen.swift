import SwiftUI

struct SettingsScreen: View {
    @EnvironmentObject var appStateManager: AppStateManager
    @ObservedObject var settings: GameSettings
    
    init(settings: GameSettings) {
        _settings = ObservedObject(initialValue: settings)
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Text("Settings")
                    .font(AppTheme.titleFont)
                    .foregroundColor(AppTheme.textColor)
                    .padding(.top, 40)
                
                iceAndColdSection
                timeAndDifficultySection
                playersAndRulesSection
                scoringSection
                safetySection
                
                CustomButton(
                    title: "Back to Menu",
                    icon: "house.fill",
                    action: {
                        appStateManager.navigate(to: .mainMenu)
                    },
                    style: .secondary
                )
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
        .background(
            ZStack {
                Image("settings_background")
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
    
    private var iceAndColdSection: some View {
        SettingsSection(title: "Ice & Cold") {
            CustomToggle(title: "Enable Ice Challenges", isOn: $settings.iceChallengesEnabled)
            
            VStack(alignment: .leading, spacing: 12) {
                Text("Ice Intensity")
                    .font(AppTheme.bodyFont)
                    .foregroundColor(AppTheme.textColor)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(IceLevel.allCases.filter { $0 != .extreme }, id: \.self) { level in
                            Button(action: {
                                settings.iceIntensity = level
                            }) {
                                HStack(spacing: 8) {
                                    Image(level.iconName)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 20, height: 20)
                                    
                                    Text(level.displayName)
                                        .font(.system(size: 14, weight: .medium, design: .rounded))
                                }
                                .foregroundColor(settings.iceIntensity == level ? AppTheme.textColor : AppTheme.secondaryTextColor)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(settings.iceIntensity == level ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(settings.iceIntensity == level ? AppTheme.primaryColor : Color.clear, lineWidth: 2)
                                )
                            }
                        }
                    }
                }
            }
            .padding(.vertical, 8)
            
            CustomToggle(title: "Allow Ice Combos", isOn: $settings.allowIceCombos)
        }
    }
    
    private var timeAndDifficultySection: some View {
        SettingsSection(title: "Time & Difficulty") {
            CustomStepper(
                title: "Challenge Duration",
                value: $settings.challengeDuration,
                range: 10...60,
                step: 5,
                suffix: "s"
            )
            
            CustomStepper(
                title: "Pause Between Players",
                value: $settings.pauseBetweenPlayers,
                range: 0...15,
                step: 1,
                suffix: "s"
            )
            
            CustomToggle(title: "Auto Difficulty Scaling", isOn: $settings.autoDifficultyScaling)
        }
    }
    
    private var playersAndRulesSection: some View {
        SettingsSection(title: "Players & Rules") {
            CustomToggle(title: "Group Voting", isOn: $settings.groupVoting)
            
            CustomToggle(title: "Host Decides", isOn: $settings.hostDecides)
            
            CustomToggle(title: "Skips Allowed", isOn: $settings.skipsAllowed)
        }
    }
    
    private var scoringSection: some View {
        SettingsSection(title: "Scoring") {
            VStack(alignment: .leading, spacing: 12) {
                Text("Scoring Type")
                    .font(AppTheme.bodyFont)
                    .foregroundColor(AppTheme.textColor)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(ScoringType.allCases, id: \.self) { type in
                            Button(action: {
                                settings.scoringType = type
                            }) {
                                Text(type.rawValue)
                                    .font(.system(size: 14, weight: .medium, design: .rounded))
                                    .foregroundColor(settings.scoringType == type ? AppTheme.textColor : AppTheme.secondaryTextColor)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 10)
                                    .background(settings.scoringType == type ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
                                    .cornerRadius(12)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(settings.scoringType == type ? AppTheme.primaryColor : Color.clear, lineWidth: 2)
                                    )
                            }
                        }
                    }
                }
            }
            .padding(.vertical, 8)
            
            CustomToggle(title: "Bonus for No Skips", isOn: $settings.bonusForNoSkips)
            
            CustomToggle(title: "Penalties", isOn: $settings.penalties)
        }
    }
    
    private var safetySection: some View {
        SettingsSection(title: "Safety") {
            CustomToggle(title: "Safety Reminder", isOn: $settings.safetyReminder)
            
            CustomStepper(
                title: "Max Ice Time",
                value: $settings.maxIceTime,
                range: 10...60,
                step: 5,
                suffix: "s"
            )
            
            CustomToggle(title: "Stop Anytime Without Penalty", isOn: $settings.stopAnytimeWithoutPenalty, isDisabled: true)
        }
    }
    
}

struct SettingsSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        CustomCard {
            VStack(alignment: .leading, spacing: 16) {
                Text(title)
                    .font(AppTheme.headingFont)
                    .foregroundColor(AppTheme.textColor)
                    .padding(.bottom, 8)
                
                VStack(spacing: 12, content: { content })
                    .foregroundColor(AppTheme.textColor)
            }
        }
        .padding(.horizontal, 20)
    }
}

struct IceIntensityButton: View {
    let level: IceLevel
    @Binding var isSelected: Bool
    
    var body: some View {
        Button(action: {
            isSelected = true
        }) {
            HStack(spacing: 8) {
                Image(level.iconName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                
                Text(level.displayName)
                    .font(.system(size: 14, weight: .medium, design: .rounded))
            }
            .foregroundColor(isSelected ? AppTheme.textColor : AppTheme.secondaryTextColor)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(isSelected ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? AppTheme.primaryColor : Color.clear, lineWidth: 2)
            )
        }
    }
}

struct ScoringTypeButton: View {
    let type: ScoringType
    @Binding var isSelected: Bool
    
    var body: some View {
        Button(action: {
            isSelected = true
        }) {
            Text(type.rawValue)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundColor(isSelected ? AppTheme.textColor : AppTheme.secondaryTextColor)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(isSelected ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isSelected ? AppTheme.primaryColor : Color.clear, lineWidth: 2)
                )
        }
    }
}

