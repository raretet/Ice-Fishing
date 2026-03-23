import SwiftUI

struct ChallengeLibraryScreen: View {
    @EnvironmentObject var appStateManager: AppStateManager
    @State private var selectedCategory: ChallengeCategory? = nil
    
    var filteredChallenges: [Challenge] {
        let all = ChallengeLibrary.challenges
        if let category = selectedCategory {
            return all.filter { $0.category == category }
        }
        return all
    }
    
    var body: some View {
        ScrollView {
                    VStack(spacing: 20) {
                        Text("Challenge Library")
                            .font(AppTheme.titleFont)
                            .foregroundColor(AppTheme.textColor)
                            .padding(.top, 40)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                CategoryButton(title: "All", isSelected: selectedCategory == nil) {
                                    selectedCategory = nil
                                }
                                
                                ForEach(ChallengeCategory.allCases, id: \.self) { category in
                                    CategoryButton(title: category.rawValue, isSelected: selectedCategory == category) {
                                        selectedCategory = category
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                        
                        LazyVStack(spacing: 16) {
                            ForEach(filteredChallenges) { challenge in
                            CustomCard {
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack {
                                        Text(challenge.title)
                                            .font(AppTheme.headingFont)
                                            .foregroundColor(AppTheme.textColor)
                                        
                                        Spacer()
                                        
                                        Text(challenge.category.rawValue)
                                            .font(AppTheme.captionFont)
                                            .foregroundColor(AppTheme.secondaryTextColor)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 4)
                                            .background(AppTheme.secondaryBackgroundColor)
                                            .cornerRadius(8)
                                    }
                                    
                                    Text(challenge.description)
                                        .font(AppTheme.bodyFont)
                                        .foregroundColor(AppTheme.secondaryTextColor)
                                    
                                    HStack(spacing: 16) {
                                        HStack(spacing: 4) {
                                            Image(systemName: "star.fill")
                                            Text("\(challenge.points) pts")
                                        }
                                        .font(AppTheme.captionFont)
                                        .foregroundColor(AppTheme.primaryColor)
                                        
                                        HStack(spacing: 4) {
                                            Image(systemName: "clock.fill")
                                            Text("\(challenge.duration)s")
                                        }
                                        .font(AppTheme.captionFont)
                                        .foregroundColor(AppTheme.secondaryTextColor)
                                        
                                        if challenge.requiresIce {
                                            HStack(spacing: 4) {
                                                Image(systemName: "snowflake")
                                                Text("Ice")
                                            }
                                            .font(AppTheme.captionFont)
                                            .foregroundColor(AppTheme.iceColor)
                                        }
                                    }
                                    
                                    if let safetyNote = challenge.safetyNote {
                                        HStack(spacing: 8) {
                                            Image(systemName: "exclamationmark.triangle.fill")
                                                .foregroundColor(AppTheme.warningColor)
                                            
                                            Text(safetyNote)
                                                .font(AppTheme.captionFont)
                                                .foregroundColor(AppTheme.warningColor)
                                        }
                                        .padding(.top, 4)
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                        }
                        .padding(.vertical, 10)
                        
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
                Image("challenge_library_background")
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

struct CategoryButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(isSelected ? AppTheme.textColor : AppTheme.secondaryTextColor)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(isSelected ? AppTheme.primaryColor : AppTheme.secondaryBackgroundColor)
                .cornerRadius(20)
        }
    }
}

