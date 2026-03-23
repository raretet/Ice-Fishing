import Foundation
import Combine

class GameSettings: ObservableObject, Codable {
    @Published var iceChallengesEnabled: Bool = true
    @Published var iceIntensity: IceLevel = .ice
    @Published var allowIceCombos: Bool = true
    @Published var challengeDuration: Int = 30
    @Published var pauseBetweenPlayers: Int = 5
    @Published var autoDifficultyScaling: Bool = false
    @Published var groupVoting: Bool = false
    @Published var hostDecides: Bool = true
    @Published var skipsAllowed: Bool = true
    @Published var scoringType: ScoringType = .fixed
    @Published var bonusForNoSkips: Bool = true
    @Published var penalties: Bool = false
    @Published var safetyReminder: Bool = true
    @Published var maxIceTime: Int = 30
    @Published var stopAnytimeWithoutPenalty: Bool = true
    @Published var animationsEnabled: Bool = true
    @Published var soundEnabled: Bool = true
    @Published var vibrationEnabled: Bool = true
    @Published var extremeModeEnabled: Bool = false
    @Published var adultModeEnabled: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case iceChallengesEnabled, iceIntensity, allowIceCombos, challengeDuration
        case pauseBetweenPlayers, autoDifficultyScaling, groupVoting, hostDecides
        case skipsAllowed, scoringType, bonusForNoSkips, penalties, safetyReminder
        case maxIceTime, stopAnytimeWithoutPenalty, animationsEnabled, soundEnabled
        case vibrationEnabled, extremeModeEnabled, adultModeEnabled
    }
    
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        iceChallengesEnabled = try container.decode(Bool.self, forKey: .iceChallengesEnabled)
        let iceIntensityRaw = try container.decode(Int.self, forKey: .iceIntensity)
        iceIntensity = IceLevel(rawValue: iceIntensityRaw) ?? .ice
        allowIceCombos = try container.decode(Bool.self, forKey: .allowIceCombos)
        challengeDuration = try container.decode(Int.self, forKey: .challengeDuration)
        pauseBetweenPlayers = try container.decode(Int.self, forKey: .pauseBetweenPlayers)
        autoDifficultyScaling = try container.decode(Bool.self, forKey: .autoDifficultyScaling)
        groupVoting = try container.decode(Bool.self, forKey: .groupVoting)
        hostDecides = try container.decode(Bool.self, forKey: .hostDecides)
        skipsAllowed = try container.decode(Bool.self, forKey: .skipsAllowed)
        let scoringTypeRaw = try container.decode(String.self, forKey: .scoringType)
        scoringType = ScoringType(rawValue: scoringTypeRaw) ?? .fixed
        bonusForNoSkips = try container.decode(Bool.self, forKey: .bonusForNoSkips)
        penalties = try container.decode(Bool.self, forKey: .penalties)
        safetyReminder = try container.decode(Bool.self, forKey: .safetyReminder)
        maxIceTime = try container.decode(Int.self, forKey: .maxIceTime)
        stopAnytimeWithoutPenalty = try container.decode(Bool.self, forKey: .stopAnytimeWithoutPenalty)
        animationsEnabled = try container.decode(Bool.self, forKey: .animationsEnabled)
        soundEnabled = try container.decode(Bool.self, forKey: .soundEnabled)
        vibrationEnabled = try container.decode(Bool.self, forKey: .vibrationEnabled)
        extremeModeEnabled = try container.decode(Bool.self, forKey: .extremeModeEnabled)
        adultModeEnabled = try container.decode(Bool.self, forKey: .adultModeEnabled)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(iceChallengesEnabled, forKey: .iceChallengesEnabled)
        try container.encode(iceIntensity.rawValue, forKey: .iceIntensity)
        try container.encode(allowIceCombos, forKey: .allowIceCombos)
        try container.encode(challengeDuration, forKey: .challengeDuration)
        try container.encode(pauseBetweenPlayers, forKey: .pauseBetweenPlayers)
        try container.encode(autoDifficultyScaling, forKey: .autoDifficultyScaling)
        try container.encode(groupVoting, forKey: .groupVoting)
        try container.encode(hostDecides, forKey: .hostDecides)
        try container.encode(skipsAllowed, forKey: .skipsAllowed)
        try container.encode(scoringType.rawValue, forKey: .scoringType)
        try container.encode(bonusForNoSkips, forKey: .bonusForNoSkips)
        try container.encode(penalties, forKey: .penalties)
        try container.encode(safetyReminder, forKey: .safetyReminder)
        try container.encode(maxIceTime, forKey: .maxIceTime)
        try container.encode(stopAnytimeWithoutPenalty, forKey: .stopAnytimeWithoutPenalty)
        try container.encode(animationsEnabled, forKey: .animationsEnabled)
        try container.encode(soundEnabled, forKey: .soundEnabled)
        try container.encode(vibrationEnabled, forKey: .vibrationEnabled)
        try container.encode(extremeModeEnabled, forKey: .extremeModeEnabled)
        try container.encode(adultModeEnabled, forKey: .adultModeEnabled)
    }
    
    init() {}
}

enum ScoringType: String, Codable, CaseIterable {
    case fixed = "Fixed"
    case dynamic = "Dynamic"
    case groupRated = "Group Rated"
}

