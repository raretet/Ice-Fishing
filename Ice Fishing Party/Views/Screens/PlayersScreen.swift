import SwiftUI

struct PlayersScreen: View {
    @StateObject private var viewModel: PlayersViewModel
    @EnvironmentObject var appStateManager: AppStateManager
    
    init(appStateManager: AppStateManager) {
        _viewModel = StateObject(wrappedValue: PlayersViewModel(appStateManager: appStateManager))
    }
    
    var body: some View {
        ScrollView {
                VStack(spacing: 20) {
                    Text("Add Players")
                        .font(AppTheme.titleFont)
                        .foregroundColor(AppTheme.textColor)
                        .padding(.top, 40)
                    
                    Text("2-10 players required")
                        .font(AppTheme.captionFont)
                        .foregroundColor(AppTheme.secondaryTextColor)
                    
                    CustomCard {
                        VStack(spacing: 16) {
                            TextField("Player name", text: $viewModel.newPlayerName)
                                .textFieldStyle(CustomTextFieldStyle())
                            
                            VStack(alignment: .leading, spacing: 16) {
                                Text("Select Avatar")
                                    .font(AppTheme.captionFont)
                                    .foregroundColor(AppTheme.secondaryTextColor)
                                
                                LazyVGrid(columns: [GridItem(.adaptive(minimum: 60), spacing: 12)], spacing: 12) {
                                    ForEach(AvatarType.allCases, id: \.self) { avatar in
                                        Button(action: {
                                            viewModel.selectedAvatar = avatar
                                        }) {
                                            ZStack {
                                                Circle()
                                                    .fill(viewModel.selectedAvatar == avatar ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
                                                    .frame(width: 50, height: 50)
                                                
                                                Image(avatar.rawValue)
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 30, height: 30)
                                            }
                                        }
                                    }
                                }
                                
                                Text("Select Color")
                                    .font(AppTheme.captionFont)
                                    .foregroundColor(AppTheme.secondaryTextColor)
                                    .padding(.top, 8)
                                
                                LazyVGrid(columns: [GridItem(.adaptive(minimum: 50), spacing: 12)], spacing: 12) {
                                    ForEach(PlayerColor.allCases, id: \.self) { color in
                                        Button(action: {
                                            viewModel.selectedColor = color
                                        }) {
                                            ZStack {
                                                Circle()
                                                    .fill(Color(color.rawValue.lowercased()))
                                                    .frame(width: 40, height: 40)
                                                
                                                if viewModel.selectedColor == color {
                                                    Circle()
                                                        .stroke(AppTheme.textColor, lineWidth: 3)
                                                        .frame(width: 40, height: 40)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            
                            CustomButton(
                                title: "Add Player",
                                icon: "plus.circle.fill",
                                action: viewModel.addPlayer,
                                isEnabled: !viewModel.newPlayerName.isEmpty && viewModel.players.count < 10
                            )
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(appStateManager.gameState.players) { player in
                            CustomCard {
                                HStack {
                                    PlayerAvatar(player: player, size: 60)
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(player.name)
                                            .font(AppTheme.headingFont)
                                            .foregroundColor(AppTheme.textColor)
                                        
                                        Text("Turn: \(player.turnOrder + 1)")
                                            .font(AppTheme.captionFont)
                                            .foregroundColor(AppTheme.secondaryTextColor)
                                    }
                                    
                                    Spacer()
                                    
                                    Button(action: {
                                        viewModel.removePlayer(player)
                                    }) {
                                        Image(systemName: "trash.fill")
                                            .foregroundColor(AppTheme.dangerColor)
                                            .font(.system(size: 20))
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                    }
                    .padding(.vertical, 10)
                    
                    CustomButton(
                        title: "Continue",
                        icon: "arrow.right.circle.fill",
                        action: viewModel.continueToIceLevel,
                        isEnabled: appStateManager.gameState.players.count >= 2
                    )
                    .padding(.horizontal, 20)
                    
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
                Image("players_background")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                AppTheme.backgroundColor
                    .opacity(0.5)
                    .ignoresSafeArea()
            }
        )
        .fixedTheme()
        .navigationBarBackButtonHidden(true)
    }
}

struct CustomTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding()
            .background(AppTheme.secondaryBackgroundColor)
            .foregroundColor(AppTheme.textColor)
            .cornerRadius(12)
            .font(AppTheme.bodyFont)
    }
}

