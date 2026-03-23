import Foundation

enum IceLevel: Int, Codable, CaseIterable {
    case frost = 1
    case ice = 2
    case arctic = 3
    case polar = 4
    case extreme = 5
    
    var displayName: String {
        switch self {
        case .frost:
            return "Frost"
        case .ice:
            return "Ice"
        case .arctic:
            return "Arctic"
        case .polar:
            return "Polar"
        case .extreme:
            return "Extreme"
        }
    }
    
    var iconName: String {
        switch self {
        case .frost:
            return "icon_snowflake_light"
        case .ice:
            return "icon_ice_block"
        case .arctic:
            return "icon_cold_face"
        case .polar:
            return "icon_snowflake_double"
        case .extreme:
            return "icon_warning_triangle"
        }
    }
    
    var description: String {
        switch self {
        case .frost:
            return "Easy"
        case .ice:
            return "Normal"
        case .arctic:
            return "Hard"
        case .polar:
            return "Very Hard"
        case .extreme:
            return "Extreme - Manual Unlock"
        }
    }
}

