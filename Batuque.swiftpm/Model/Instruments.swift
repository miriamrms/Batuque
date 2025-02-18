//
//  File 2.swift
//  Batuque
//
//  Created by Miriam Mendes on 14/02/25.
//

import Foundation
import SwiftUI

enum Instruments: String, CaseIterable, Codable{
    case bumbo = "Bumbo"
    case tarol = "Tarol"
    case ganza = "Ganzá"
    case gongue = "Gonguê"
    case trompete = "Trompete"
    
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
}
