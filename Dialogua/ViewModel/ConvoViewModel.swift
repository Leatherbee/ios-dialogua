////
////  ConvoViewModel.swift
////  Spech
////
////  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
////
//
//import Combine
//import Foundation
//
//final class ConvoViewModel: ObservableObject {
//    @Published var lastUserText: String = ""
//    @Published var lastAIText: String = ""
//    @Published var isListening: Bool = false
//
//    let asr: SpeechRecognizer
//    let llm: GeminiClientService
//    let speaker = SpeakerService()
//
//    init(asr: SpeechRecognizer = SpeechRecognizer(),
//         llm: GeminiClientService = GeminiClientService()) {
//        self.asr = asr
//        self.llm = llm
//
//        // When STT finishes, send to LLM then speak
//        self.asr.onFinalTranscript = { [weak self] finalText in
//            guard let self = self else { return }
//            Task { @MainActor in
//                self.lastUserText = finalText
//                self.isListening = false
//                let reply = await self.llm.sendRequest(prompt: finalText)
//                self.lastAIText = reply
//                self.speaker.speak(reply, language: "id-ID") // or "en-US"
//            }
//        }
//    }
//
//    func startListening() {
//        // barge-in: if TTS talking, stop it before capturing mic
//        if speaker.isSpeaking { speaker.stop() }
//        asr.clearTranscript()
//        asr.startRecording()
//        isListening = true
//    }
//
//    func stopListening() {
//        asr.stopRecording()
//        isListening = false
//    }
//    
//    func forceStopListening() {
//        asr.stopRecording()
//        speaker.stop()
//        asr.clearTranscript()
//    }
//}
