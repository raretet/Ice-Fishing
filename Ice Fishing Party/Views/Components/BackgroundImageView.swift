import SwiftUI

struct BackgroundImageView: View {
    let imageName: String
    var overlayOpacity: Double = 0.3
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
                
                AppTheme.backgroundColor
                    .opacity(overlayOpacity)
            }
        }
        .edgesIgnoringSafeArea(.all)
    }
}

