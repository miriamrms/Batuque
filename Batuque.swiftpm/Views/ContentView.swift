import SwiftUI
import SpriteKit
import Foundation

struct ContentView: View {
    
    @StateObject private var gameController = GameController.shared
    
    let soundPlayer = SoundPlayer()
    
    var gameScene: PathGame {
        let scene = PathGame()
        scene.scaleMode = .fill
        return scene
    }
    
    var body: some View {
        VStack {
            
            HomeView()

//soundPlayer.playSound(name: "successSound", type: "mp3")

        }
    }
}

#Preview {
    ContentView()
}

