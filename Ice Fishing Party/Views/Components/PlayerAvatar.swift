import SwiftUI

struct PlayerAvatar: View {
    let player: Player
    var size: CGFloat = 80
    
    var body: some View {
        ZStack {
            Circle()
                .fill(Color(player.color.rawValue.lowercased()))
                .frame(width: size, height: size)
                .shadow(color: Color.black.opacity(0.3), radius: 5, x: 0, y: 2)
            
            Image(player.avatar.rawValue)
                .resizable()
                .scaledToFill()
                .frame(width: size * 0.9, height: size * 0.9)
                .clipShape(Circle())
        }
    }
}

extension Color {
    init(_ name: String) {
        switch name {
        case "blue":
            self = Color(red: 0.2, green: 0.5, blue: 1.0)
        case "red":
            self = Color(red: 1.0, green: 0.3, blue: 0.3)
        case "green":
            self = Color(red: 0.2, green: 0.8, blue: 0.4)
        case "yellow":
            self = Color(red: 1.0, green: 0.8, blue: 0.2)
        case "purple":
            self = Color(red: 0.7, green: 0.3, blue: 1.0)
        case "orange":
            self = Color(red: 1.0, green: 0.5, blue: 0.2)
        case "pink":
            self = Color(red: 1.0, green: 0.4, blue: 0.7)
        case "cyan":
            self = Color(red: 0.2, green: 0.9, blue: 0.9)
        default:
            self = .blue
        }
    }
}

