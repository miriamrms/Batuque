//
//  SoundPlayer.swift
//  Batuque
//
//  Created by Miriam Mendes on 10/02/25.
//

import Foundation
import AVFoundation

@MainActor var player: AVAudioPlayer = AVAudioPlayer()

class SoundPlayer {
    
    @MainActor
    func playSound(name: String, type: String) {
        if let path = Bundle.main.path(forResource: name, ofType: type) {
            do {
                player = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                player.play()
            } catch {
                print("ERRO: \(error)")
            }
        }
    }
    
    @MainActor
    func stopSound() {
        player.stop()
        player.currentTime = 0
        
    }
}
