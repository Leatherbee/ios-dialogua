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
    
    /// Append incoming audio chunk (used for streaming TTS)
    func appendChunk(_ chunk: Data) {
        audioData.append(chunk)
    }
    
    /// Play after all streaming chunks have been received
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
    
    /// Play a fully downloaded audio file (non-streaming case)
    func playFile(at url: URL) {
        do {
            stop() // stop any previous playback

            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
            
            print("DEBUG: Playing audio file directly: \(url)")
        } catch {
            print("ERROR: Failed to play audio file: \(error)")
        }
    }
    
    /// Stop current playback and clear buffer
    func stop() {
        if audioPlayer?.isPlaying == true {
            audioPlayer?.stop()
            print("DEBUG: Audio playback stopped.")
        }
        audioPlayer = nil
        audioData = Data()
    }
}
