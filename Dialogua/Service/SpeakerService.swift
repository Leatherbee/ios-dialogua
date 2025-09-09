//
//  Speaker.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import AVFoundation

final class SpeakerService {
    private let synth = AVSpeechSynthesizer()

    init() {
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    func speak(_ text: String, language: String = "id-ID") {
        let u = AVSpeechUtterance(string: text)
        u.voice = AVSpeechSynthesisVoice(language: language)
        u.rate = AVSpeechUtteranceDefaultSpeechRate
        synth.speak(u)
    }

    func stop() { synth.stopSpeaking(at: .immediate) }
    var isSpeaking: Bool { synth.isSpeaking }
}
