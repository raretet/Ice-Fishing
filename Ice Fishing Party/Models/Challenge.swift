import Foundation

struct Challenge: Identifiable, Codable {
    let id: UUID
    let title: String
    let description: String
    let category: ChallengeCategory
    let difficulty: IceLevel
    let duration: Int
    let points: Int
    let requiresIce: Bool
    let safetyNote: String?
    let comboMultiplier: Double?
    
    init(id: UUID = UUID(), title: String, description: String, category: ChallengeCategory, difficulty: IceLevel, duration: Int, points: Int, requiresIce: Bool, safetyNote: String? = nil, comboMultiplier: Double? = nil) {
        self.id = id
        self.title = title
        self.description = description
        self.category = category
        self.difficulty = difficulty
        self.duration = duration
        self.points = points
        self.requiresIce = requiresIce
        self.safetyNote = safetyNote
        self.comboMultiplier = comboMultiplier
    }
}

enum ChallengeCategory: String, Codable, CaseIterable {
    case noIce = "No Ice"
    case withIce = "With Ice"
    case social = "Social"
    case fishing = "Fishing"
}

struct ChallengeLibrary {
    static let challenges: [Challenge] = [
        Challenge(title: "Freeze", description: "Freeze completely and don't move for the entire duration", category: .noIce, difficulty: .frost, duration: 10, points: 10, requiresIce: false),
        Challenge(title: "Don't Blink", description: "Keep your eyes open without blinking", category: .noIce, difficulty: .frost, duration: 15, points: 15, requiresIce: false),
        Challenge(title: "Frozen Voice", description: "Speak in a completely frozen, shivering voice", category: .noIce, difficulty: .ice, duration: 20, points: 20, requiresIce: false),
        Challenge(title: "One Leg Stand", description: "Stand on one leg without moving", category: .noIce, difficulty: .ice, duration: 20, points: 20, requiresIce: false),
        Challenge(title: "Ice in Palm", description: "Hold a small piece of ice in your open palm", category: .withIce, difficulty: .frost, duration: 15, points: 25, requiresIce: true, safetyNote: "Small ice pieces only. Stop if it becomes too uncomfortable."),
        Challenge(title: "Ice + Eye Contact", description: "Hold ice in palm while maintaining eye contact with another player", category: .withIce, difficulty: .ice, duration: 20, points: 35, requiresIce: true, safetyNote: "Maximum 30 seconds. Stop if needed."),
        Challenge(title: "Ice + Speech", description: "Hold ice while speaking clearly about your fishing experience", category: .withIce, difficulty: .arctic, duration: 25, points: 45, requiresIce: true, safetyNote: "Keep speech clear. Stop if too difficult."),
        Challenge(title: "Dual Ice Hold", description: "Hold ice pieces in both hands simultaneously", category: .withIce, difficulty: .arctic, duration: 20, points: 50, requiresIce: true, safetyNote: "Both hands open. Stop if uncomfortable."),
        Challenge(title: "I'm Not Cold", description: "Act completely normal and say 'I'm not cold at all' while others judge your acting", category: .social, difficulty: .frost, duration: 15, points: 20, requiresIce: false),
        Challenge(title: "Frozen Face", description: "Make the most frozen, shivering face possible", category: .social, difficulty: .ice, duration: 10, points: 15, requiresIce: false),
        Challenge(title: "Slow Motion Fisher", description: "Act out a fisherman in slow motion", category: .social, difficulty: .ice, duration: 20, points: 25, requiresIce: false),
        Challenge(title: "Cold Victory", description: "Celebrate a fishing victory while shivering from cold", category: .social, difficulty: .arctic, duration: 15, points: 30, requiresIce: false),
        Challenge(title: "Ice Hole Fishing", description: "Act out fishing through an ice hole with frozen hands", category: .fishing, difficulty: .ice, duration: 25, points: 35, requiresIce: false),
        Challenge(title: "Polar Explorer", description: "Narrate your polar exploration while holding ice", category: .fishing, difficulty: .arctic, duration: 30, points: 50, requiresIce: true, safetyNote: "Keep narration going. Stop if too difficult."),
    ]
    
    static func getChallenges(for mode: GameMode, iceLevel: IceLevel, includeIce: Bool) -> [Challenge] {
        var filtered = challenges
        
        if !includeIce {
            filtered = filtered.filter { !$0.requiresIce }
        }
        
        switch mode {
        case .party:
            return filtered.filter { $0.difficulty.rawValue <= iceLevel.rawValue }
        case .hardcore:
            filtered = filtered.filter { $0.category == .withIce || $0.category == .noIce }
            return filtered.filter { $0.difficulty.rawValue <= iceLevel.rawValue }
        case .funAndSocial:
            return filtered.filter { $0.category == .social || $0.category == .noIce }
        case .fishingTheme:
            return filtered.filter { $0.category == .fishing || $0.category == .noIce }
        }
    }
}

