//
//  ConversationViewModel.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 14/09/25.
//
import Foundation
import Combine

@MainActor
class ConversationViewModel: ObservableObject {
    @Published var userText: String = ""
    @Published var isRecording = false
    @Published var isStreaming = false
    @Published var hasAudio = false
    @Published var errorMessage: String? = nil

    private let speechRecognizer = SpeechRecognizer()
    private let apiService = APIService()
    private let audioPlayer = AudioStreamPlayer()

    private var cancellables = Set<AnyCancellable>()
    private var lastTranscript: String = ""
    private var silenceTimer: Timer?
    
    private var isAIBusy = false  // true saat AI sedang streaming audio

    func startRecording() throws {
        print("DEBUG: Attempting to start recording...")

        try speechRecognizer.startRecording()
        isRecording = true
        hasAudio = false
        errorMessage = nil

        // Observe partial transcript changes
        speechRecognizer.$transcript
            .receive(on: DispatchQueue.main)
            .sink { [weak self] newTranscript in
                self?.handlePartialTranscript(newTranscript)
            }
            .store(in: &cancellables)

        print("DEBUG: Recording started and observing transcripts.")
    }

    private func handlePartialTranscript(_ text: String) {
        guard !text.isEmpty else { return }

        // Jangan kirim kalau AI sedang streaming
        if isAIBusy {
            return
        }

        print("DEBUG: Partial transcript: \(text)")
        userText = text

        // Reset timer ketika user bicara
        silenceTimer?.invalidate()
        silenceTimer = Timer.scheduledTimer(withTimeInterval: 1.5, repeats: false) { [weak self] _ in
            self?.finalizeTranscript()
        }
    }


    /// Called when silence is detected
    private func finalizeTranscript() {
        silenceTimer?.invalidate()

        let finalSentence = userText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !finalSentence.isEmpty else { return }

        print("DEBUG: Silence detected, sending final transcript: \(finalSentence)")

        // Stop mic sementara supaya tidak overlap
        speechRecognizer.stopRecording()
        isRecording = false
        isAIBusy = true

        Task {
            await sendToBackendStreaming(finalSentence)

            // Setelah backend selesai, restart mic
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                self.isAIBusy = false
                do {
                    print("DEBUG: Restarting SpeechRecognizer after AI response...")
                    try self.startRecording()
                } catch {
                    print("ERROR: Failed to restart recording: \(error)")
                }
            }
        }
    }
    
    private func sendToBackendStreaming(_ text: String) async {
        print("DEBUG: Starting streaming for text: \(text)")
        isStreaming = true

        do {
            audioPlayer.stop()
            let stream = try await apiService.fetchAudioStream(from: text)

            for try await chunk in stream {
                print("DEBUG: Received audio chunk")
                audioPlayer.appendChunk(chunk)
                audioPlayer.playWhenReady()
            }

            print("DEBUG: Streaming finished.")
            hasAudio = true
        } catch {
            errorMessage = "Error streaming audio: \(error.localizedDescription)"
            print("ERROR: \(errorMessage!)")
        }

        isStreaming = false
    }




    private func sendToBackend(_ text: String) async {
        // Skip very short or incomplete sentences
        guard text.split(separator: " ").count >= 3 else {
            print("DEBUG: Skipping short final sentence: \(text)")
            return
        }

        // Stop any currently playing audio
        audioPlayer.stop()

        do {
            isStreaming = true
            let stream = try await apiService.fetchAudioStream(from: text)

            for try await chunk in stream {
                print("DEBUG: Received audio chunk")
                audioPlayer.appendChunk(chunk)
            }

            audioPlayer.playWhenReady()
            hasAudio = true
        } catch {
            errorMessage = "Error streaming audio: \(error.localizedDescription)"
            print("ERROR: \(errorMessage!)")
        }

        isStreaming = false
    }

    func stopEverything() {
        print("DEBUG: Stopping everything...")
        speechRecognizer.stopRecording()
        audioPlayer.stop()
        silenceTimer?.invalidate()
        isRecording = false
        isStreaming = false
        cancellables.removeAll()
    }
}







