import Foundation

struct Player: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var avatar: AvatarType
    var color: PlayerColor
    var score: Int
    var turnOrder: Int
    var completedChallenges: Int
    var skippedChallenges: Int
    var titles: [String]
    
    init(id: UUID = UUID(), name: String, avatar: AvatarType = .none, color: PlayerColor = .blue, score: Int = 0, turnOrder: Int = 0) {
        self.id = id
        self.name = name
        self.avatar = avatar
        self.color = color
        self.score = score
        self.turnOrder = turnOrder
        self.completedChallenges = 0
        self.skippedChallenges = 0
        self.titles = []
    }
}

enum AvatarType: String, Codable, CaseIterable {
    case none = "avatar_base"
    case hat1 = "avatar_hat1"
    case hat2 = "avatar_hat2"
    case beard1 = "avatar_beard1"
    case beard2 = "avatar_beard2"
    case glasses1 = "avatar_glasses1"
    case glasses2 = "avatar_glasses2"
    
    var displayName: String {
        switch self {
        case .none:
            return "Base"
        case .hat1:
            return "Beanie"
        case .hat2:
            return "Cap"
        case .beard1:
            return "Short Beard"
        case .beard2:
            return "Long Beard"
        case .glasses1:
            return "Sunglasses"
        case .glasses2:
            return "Goggles"
        }
    }
}

enum PlayerColor: String, Codable, CaseIterable {
    case blue = "Blue"
    case red = "Red"
    case green = "Green"
    case yellow = "Yellow"
    case purple = "Purple"
    case orange = "Orange"
    case pink = "Pink"
    case cyan = "Cyan"
}

