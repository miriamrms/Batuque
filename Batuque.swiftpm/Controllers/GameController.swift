//
//  GameController.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import Foundation
import SwiftUI

struct Line: Equatable{
    var points = [CGPoint]()
    var color: Color
    var lineWidth: Double
}

class GameController: ObservableObject{
    
    @MainActor
    static var shared = GameController()
    
    //PaintGame
    @Published var currLine = Line(color: Colors.eraser.colorCode, lineWidth: 30.0)
    @Published var lines: [Line] = []
    @Published var colorSelected: Colors = .bluePen
    @Published var sizeSelected: Double = 30.0
    
    
    
    func resetGame(){
        
    }
}
