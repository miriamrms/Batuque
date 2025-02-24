//
//  Credits.swift
//  Batuque
//
//  Created by Miriam Mendes on 21/02/25.
//

enum Credits: String, CaseIterable, Codable{
    case illustrations = "Illustrations and Design"
    case sounds = "Sounds"
    case fonts = "Fonts"
    
    var instrumentsImage: String{
        switch self{
        case .illustrations:
            return "All illustrations and design were created by Miriam Mendes, the owner of this project, entirely by hand, using Adobe Illustrator for the drawings and Figma for the prototype."
        case .sounds:
            return """
                The sounds of the bass drum (bumbo), snare drum (tarol), "ganzá", and "gonguê" were recorded at the Department of Music at the Federal University of Pernambuco (Universidade Federal de Pernambuco) and edited in GarageBand.
                
                The sound of the trumpet is from Freesound:
                Trumpet1.wav by Harbour11 -- https://freesound.org/s/194625/ -- License: Attribution 4.0
                
                The success and error sounds are from Pixabay: 
                successSound: level-up-2-199574.mp3 pixabay.com/sound-effects/level-up-2-199574 
                Sound Effect by Universfield from Pixabay
                error: Error.mp3 pixabay.com/sound-effects/error-126627/ 
                Sound Effect by Shagor Miah from Pixabay
                
                The condado sound (the end music) is an excerpt from Musica Dois of the album Condado, Brazil | Feb 2016 by "Maracatu de Baque Solto Estrela De Ouro."
                Recorded live on February 24th, 2016 by Tyler Wood in Condado, Brazil. Mixed and mastered by Tyler Wood at Sauce Farm Studio, Catskill, NY. Produced by Hatim Belyamani.
                Released under a Creative Commons BY-NC-SA 3.0 license.
                Access the full work and more information on Bandcamp: https://remixculture.bandcamp.com/album/condado-brazil-feb-2016
                """
        case .fonts:
            return """
                The Barrio font was used for the app title, credits, and the name of the block:
                "The Barrio Project" font, Copyright 2016 The Barrio Project Authors (omnibus.type@gmail.com), licensed under the SIL Open Font License, Version 1.1.
                This Font Software is licensed under the SIL Open Font License, Version 1.1. Full details and FAQ available at: https://openfontlicense.org.
                
                The SF Pro Rounded font was used for the texts:
                "SF Pro Rounded" font, Copyright 2025 Apple Inc. All rights reserved. Used under license.
                """
        }
    }
    
    
}
