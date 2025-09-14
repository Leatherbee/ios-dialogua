//
//  AudioStreamPlayer.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 14/09/25.
//

import AVFoundation

class AudioStreamPlayer: ObservableObject {
    private var audioPlayer: AVAudioPlayer?
    private var audioData = Data()
    
    func appendChunk(_ chunk: Data) {
        audioData.append(chunk)
    }
    
    func playWhenReady() {
        guard !audioData.isEmpty else {
            print("DEBUG: No audio data to play.")
            return
        }

        do {
            let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent("tts_temp.mp3")
            try audioData.write(to: tempURL)

            audioPlayer = try AVAudioPlayer(contentsOf: tempURL)
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
            
            print("DEBUG: Playing audio from streaming buffer: \(tempURL)")
        } catch {
            print("ERROR: Failed to play audio from buffer: \(error)")
        }
    }
    
    func playFile(at url: URL) {
        do {
            stop()

            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
            
            print("DEBUG: Playing audio file directly: \(url)")
        } catch {
            print("ERROR: Failed to play audio file: \(error)")
        }
    }
    
    func stop() {
        if audioPlayer?.isPlaying == true {
            audioPlayer?.stop()
            print("DEBUG: Audio playback stopped.")
        }
        audioPlayer = nil
        audioData = Data()
    }
}
