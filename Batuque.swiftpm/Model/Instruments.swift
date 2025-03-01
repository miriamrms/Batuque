//
//  File 2.swift
//  Batuque
//
//  Created by Miriam Mendes on 14/02/25.
//

import Foundation
import SwiftUI

//used on InstrumentsGameView
enum Instruments: String, CaseIterable, Codable{
    
    case bumbo = "Bass Drum (Bumbo)"
    case tarol = "Snare Drum (Tarol)"
    case ganza = "\"Ganzá\""
    case gongue = "\"Gonguê\""
    case trompete = "Trumpet (Trompete)"
    
    var instrumentsImage: String{
        switch self{
        case .bumbo:  
            return "bumbo"
        case .tarol:
            return "tarol"
        case .ganza:
            return "ganza"
        case .gongue:
            return "gongue"
        case .trompete:
            return "trompete"
        }
    }
    
    var imagePlaceholder: String{
        switch self{
        case .bumbo:  
            return "bumboPlaceholder"
        case .tarol:
            return "tarolPlaceholder"
        case .ganza:
            return "ganzaPlaceholder"
        case .gongue:
            return "gonguePlaceholder"
        case .trompete:
            return "trompetePlaceholder"
        }
    }
    
    var droppedImage: String{
        switch self{
        case .bumbo:  
            return "droppedBumbo"
        case .tarol:
            return "droppedTarol"
        case .ganza:
            return "droppedGanza"
        case .gongue:
            return "droppedGongue"
        case .trompete:
            return "droppedTrompete"
        }
    }
    
    var instrumentOffset: CGFloat {
        switch self {
        case .bumbo:
            return -80
        case .tarol:
            return 200
        case .ganza:
            return -70
        case .gongue:
            return 200
        case .trompete:
            return 100
        }
    }
    
    var soundName: String{
        switch self{
        case .bumbo:
            return "bumbo"
        case .tarol:
            return "tarol"
        case .ganza:
            return "ganza"
        case .gongue:
            return "gongue"
        case .trompete:
            return "trompete"
        }
    }
}
