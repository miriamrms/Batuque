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
    @Published var currLine = Line(color: PenColors.bluePen.colorCode, lineWidth: 30.0)
    @Published var lines: [Line] = []
    @Published var colorSelected: PenColors = .bluePen
    @Published var sizeSelected: Double = 30.0
    
    @Published var firstPlay: Bool = true
    
    @Published var image: UIImage?
    
    @Published var pathCompleted = false
    @Published var resetPathGame: Bool = false
    
    func resetGame(){
        
        currLine = Line(color: PenColors.bluePen.colorCode, lineWidth: 30.0)
        lines.removeAll()
        colorSelected = .bluePen
        sizeSelected = 30.0
        
        firstPlay = true
        
        image = nil
        
        pathCompleted = false
        resetPathGame = false
        
    }
}
