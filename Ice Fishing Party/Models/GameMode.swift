import Foundation

enum GameMode: String, Codable, CaseIterable {
    case party = "Party Mode"
    case hardcore = "Hardcore Ice"
    case funAndSocial = "Fun & Social"
    case fishingTheme = "Ice Fishing Theme"
    
    var description: String {
        switch self {
        case .party:
            return "Balanced challenges with scoring and winner at the end"
        case .hardcore:
            return "More ice challenges, higher points, limited skips"
        case .funAndSocial:
            return "More acting and funny challenges, minimal physics"
        case .fishingTheme:
            return "Only fishing, cold, and northern themed challenges"
        }
    }
    
    var allowsSkips: Bool {
        switch self {
        case .hardcore:
            return false
        default:
            return true
        }
    }
}

