//
//  AudioStreamPlayer.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 14/09/25.
//

import AVFoundation

class AudioStreamPlayer: NSObject, ObservableObject {
    @Published var isPlaying = false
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
    
    func playAudio(data: Data) {
        do {
            stop()
            
            // Detect audio format and use appropriate file extension
            let fileExtension = detectAudioFormat(data: data)
            let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent("tts_direct_\(UUID().uuidString).\(fileExtension)")
            try data.write(to: tempURL)
            
            audioPlayer = try AVAudioPlayer(contentsOf: tempURL)
            audioPlayer?.delegate = self
            audioPlayer?.prepareToPlay()
            
            if audioPlayer?.play() == true {
                isPlaying = true
                print("DEBUG: Playing audio from direct data, size: \(data.count) bytes, format: \(fileExtension)")
            } else {
                print("ERROR: Failed to start audio playback")
            }
        } catch {
            print("ERROR: Failed to play audio from data: \(error)")
        }
    }
    
    private func detectAudioFormat(data: Data) -> String {
        // Check for MP3 headers
        if data.starts(with: [0xFF, 0xFB]) || data.starts(with: [0xFF, 0xFA]) || data.starts(with: [0x49, 0x44, 0x33]) {
            return "mp3"
        }
        // Check for WAV header "RIFF"
        else if data.starts(with: [0x52, 0x49, 0x46, 0x46]) {
            return "wav"
        }
        // Default to mp3 if format is unknown
        else {
            return "mp3"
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
        isPlaying = false
    }
}

extension AudioStreamPlayer: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        isPlaying = false
        print("DEBUG: Audio playback finished successfully: \(flag)")
    }
    
    func audioPlayerDecodeErrorDidOccur(_ player: AVAudioPlayer, error: Error?) {
        isPlaying = false
        if let error = error {
            print("ERROR: Audio decode error: \(error)")
        }
    }
}
