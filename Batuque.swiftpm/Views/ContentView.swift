import SwiftUI
import SpriteKit
import Foundation

struct ContentView: View {
    
    @StateObject private var gameController = GameController.shared
    
    let soundPlayer = SoundPlayer()
    
    
    var body: some View {
        VStack {
            
            PaintGameView()

//soundPlayer.playSound(name: "successSound", type: "mp3")

        }
    }
}

#Preview {
    ContentView()
}

