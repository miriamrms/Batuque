//
//  Pencil.swift
//  Batuque
//
//  Created by Miriam Mendes on 11/02/25.
//

import SwiftUI

//used on PaintGameView
enum PenColors: String, CaseIterable, Codable{
    case bluePen = "bluePen"
    case redPen = "redPen"
    case yellowPen = "yellowPen"
    case greenPen = "greenPen"
    case eraser = "eraser"
    
    var colorCode: Color{
        switch self{
        case .bluePen:
            return Color.colors.blue1
        case .redPen:
            return Color.colors.red1
        case .yellowPen:
            return Color.colors.yellow1
        case .greenPen:
            return Color.colors.green1
        case .eraser:
            return Color.white
        }
    }
    
    var colorStroke: Color{
        switch self{
        case .bluePen:
            return Color.colors.blue3
        case .redPen:
            return Color.colors.red3
        case .yellowPen:
            return Color.colors.orange1
        case .greenPen:
            return Color.colors.green3
        case .eraser:
            return Color.colors.blue1
        }
    }
    
    var imageName: String {
        return self.rawValue
    }
    
    
}
