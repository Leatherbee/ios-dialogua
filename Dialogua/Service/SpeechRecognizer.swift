////
////  SpeechRecognizer.swift
////  Dialogua
////
////  Created by Pramuditha Muhammad Ikhwan on 14/09/25.
////
//import Foundation
//import Speech
//import AVFoundation
//
//@MainActor
//class SpeechRecognizer: NSObject, ObservableObject {
//    @Published var transcript: String = ""
//    
//    private let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "id-ID")) // Indonesian
//    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
//    private var recognitionTask: SFSpeechRecognitionTask?
//    private let audioEngine = AVAudioEngine()
//    
//    func startRecording() throws {
//        print("DEBUG: SpeechRecognizer starting recording...")
//
//        // Configure audio session
//        let audioSession = AVAudioSession.sharedInstance()
//        try audioSession.setCategory(.playAndRecord, mode: .measurement, options: [.duckOthers, .defaultToSpeaker])
//        try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
//
//        guard SFSpeechRecognizer.authorizationStatus() == .authorized else {
//            throw NSError(domain: "SpeechRecognizer", code: 1,
//                          userInfo: [NSLocalizedDescriptionKey: "Speech recognition not authorized"])
//        }
//
//        // Stop previous session if any
//        if audioEngine.isRunning {
//            stopRecording()
//        }
//
//        // Setup recognition request
//        recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
//        guard let recognitionRequest = recognitionRequest else { return }
//        recognitionRequest.shouldReportPartialResults = true
//
//        // Get microphone format
//        let inputNode = audioEngine.inputNode
//        let recordingFormat = inputNode.outputFormat(forBus: 0)
//        print("DEBUG: Mic format - sampleRate: \(recordingFormat.sampleRate), channels: \(recordingFormat.channelCount)")
//
//        // Install tap to capture audio
//        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { buffer, _ in
//            recognitionRequest.append(buffer)
//        }
//
//        audioEngine.prepare()
//        try audioEngine.start()
//
//        // Start recognition task
//        recognitionTask = recognizer?.recognitionTask(with: recognitionRequest) { [weak self] result, error in
//            guard let self = self else { return }
//            if let result = result {
//                let partial = result.bestTranscription.formattedString
//                self.transcript = partial
//                print("DEBUG: Partial transcript: \(partial)")
//            }
//
//            if error != nil || (result?.isFinal ?? false) {
//                self.stopRecording()
//            }
//        }
//
//        print("DEBUG: SpeechRecognizer started successfully.")
//    }
//
//    func stopRecording() {
//        print("DEBUG: SpeechRecognizer stopping recording...")
//        audioEngine.stop()
//        audioEngine.inputNode.removeTap(onBus: 0)
//        recognitionRequest?.endAudio()
//        recognitionTask?.cancel()
//        recognitionTask = nil
//    }
//}
//
//
