import SwiftUI
import SpriteKit
import Foundation

struct ContentView: View {
    
    @StateObject private var gameController = GameController.shared
    
    let soundPlayer = SoundPlayer()
    
    var body: some View {
        VStack {
            HomeView()

        }
    }
}

#Preview {
    ContentView()
}

