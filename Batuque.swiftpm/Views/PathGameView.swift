//
//  SwiftUIView.swift
//  Batuque
//
//  Created by Miriam Mendes on 11/02/25.
//

import SwiftUI

struct PathGameView: View {
    
    var gameScene: PathGame {
        let scene = PathGame()
        scene.scaleMode = .fill
        return scene
    }
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PathGameView()
}
