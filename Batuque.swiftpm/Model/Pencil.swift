//
//  Pencil.swift
//  Batuque
//
//  Created by Miriam Mendes on 11/02/25.
//

import SwiftUI

enum Colors: String, CaseIterable, Codable{
    case bluePen = "bluePen"
    case redPen = "redPen"
    case yellowPen = "yellowPen"
    case greenPen = "greenPen"
    case eraser = "eraser"
    
    var colorCode: Color{
        switch self{
        case .bluePen:
            return Color(.blue1)
        case .redPen:
            return Color(.red1)
        case .yellowPen:
            return Color(.yellow1)
        case .greenPen:
            return Color(.green1)
        case .eraser:
            return Color.white
        }
    }
    
    var imageName: String {
        return self.rawValue
    }
    
    var offsetSelected: CGFloat {
        return 5
    }
    var offset: CGFloat {
        return 50
    }
    
}
