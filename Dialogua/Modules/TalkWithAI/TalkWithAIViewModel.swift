//
//  TalkWithAIViewModel.swift
//  Dialogua
//
//  Created by Assistant on 25/01/25.
//

import Foundation
import Combine
import Alamofire

@MainActor
class TalkWithAIViewModel: ObservableObject {
    @Published var isConnecting = false
    @Published var isConnected = false
    @Published var isRecording = false
    @Published var isAISpeaking = false
    @Published var userText: String = ""
    @Published var aiResponse: String = ""
    @Published var errorMessage: String? = nil
    @Published var callEnded = false
    
    private let repository = TalkWithAIRepository()
    private let speechRecognizer = SpeechRecognizer()
    private let audioPlayer = AudioStreamPlayer()
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setupObservers()
    }
    
    private func setupObservers() {
        // Observe audio player playing state
        audioPlayer.$isPlaying
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isPlaying in
                self?.isAISpeaking = isPlaying
            }
            .store(in: &cancellables)
        
        // Observe speech recognizer transcript
        speechRecognizer.$transcript
            .receive(on: DispatchQueue.main)
            .sink { [weak self] transcript in
                self?.userText = transcript
            }
            .store(in: &cancellables)
    }
    
    func startConnection() {
        isConnecting = true
        errorMessage = nil
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.isConnecting = false
            self.isConnected = true
        }
    }
    
    func startRecording() {
        guard !isRecording && !isAISpeaking else { return }
        
        do {
            try speechRecognizer.startRecording()
            isRecording = true
            errorMessage = nil
        } catch {
            errorMessage = "Failed to start recording: \(error.localizedDescription)"
        }
    }
    
    func stopRecording() {
        guard isRecording else { return }
        
        speechRecognizer.stopRecording()
        isRecording = false
        
        if !userText.isEmpty {
            sendMessageToAI(userText)
        }
    }
    
    private func sendMessageToAI(_ message: String) {
        // Skip very short or incomplete messages
        guard message.trimmingCharacters(in: .whitespacesAndNewlines).count >= 3 else {
            print("DEBUG: Skipping short message: \(message)")
            userText = ""
            return
        }
        
        // Stop any currently playing audio
        audioPlayer.stop()
        
        aiResponse = "AI is thinking..."
        errorMessage = nil
        
        // Use the new chat-to-speech endpoint
        repository.getChatToSpeech(message: message) { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                
                switch result {
                case .success(let audioData):
                    print("DEBUG: Received chat-to-speech audio data, size: \(audioData.count) bytes")
                    
                    // Play the audio data (AudioStreamPlayer handles format detection)
                    self.audioPlayer.playAudio(data: audioData)
                    self.aiResponse = "AI responded to: \(message)"
                    print("DEBUG: Chat-to-speech finished successfully")
                case .failure(let error):
                    self.errorMessage = "Failed to get AI response: \(error.localizedDescription)"
                    print("ERROR: \(self.errorMessage!)")
                }
            }
        }
        
        // Clear user text after sending
        userText = ""
    }
    

    
    func endCall() {
        speechRecognizer.stopRecording()
        audioPlayer.stop()
        isRecording = false
        isAISpeaking = false
        isConnected = false
        callEnded = true
    }
    
    func resetCall() {
        isConnecting = false
        isConnected = false
        isRecording = false
        isAISpeaking = false
        userText = ""
        aiResponse = ""
        errorMessage = nil
        callEnded = false
    }
}

