//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 11/02/25.
//

import SwiftUI
import SpriteKit

struct PathGameView: View {
    
    @StateObject private var gameController = GameController.shared
    
    @State var showPathIntroduction: Bool = true
    
    var gameScene: PathGame {
        guard let scene = PathGame(fileNamed: "PathGame") else{
            fatalError("Could not load scene 'GameScene' from .sks file.")
        }
        return scene
    }
    
    
    var body: some View {
        VStack{
            SpriteView(scene: gameScene)
                .ignoresSafeArea()
        }
        .ignoresSafeArea()
        .overlay {
            PathtHudView()
            if showPathIntroduction {
                PathIntroductionView(showPathIntroduction: $showPathIntroduction)
            }
        }
        .navigationDestination(isPresented: $gameController.pathCompleted) {
            withAnimation {
                InstrumentsGameView()
                    .navigationBarBackButtonHidden(true)
            }
        }
        
    }
}

#Preview {
    PathGameView()
}
