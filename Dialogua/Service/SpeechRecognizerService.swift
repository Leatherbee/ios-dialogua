//
//  SpeechRecognizer.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import Foundation
import Speech
import AVFoundation

final class SpeechRecognizer: NSObject, ObservableObject {
    @Published var transcript: String = ""
    @Published var isRecording: Bool = false
    @Published var isAvailable: Bool = false
    @Published var errorMessage: String?

    private let audioEngine = AVAudioEngine()
    private var speechRecognizer: SFSpeechRecognizer?
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    
    private var retryCount = 0
    private let maxRetryCount = 3

    private let targetLocale: Locale = Locale(identifier: "id-ID")
    
    var onFinalTranscript: ((String) -> Void)?   //

    override init() {
        super.init()
        let recognizer = SFSpeechRecognizer(locale: targetLocale)
        self.speechRecognizer = recognizer
        recognizer?.delegate = self
    }

    deinit {
        stopRecording()
    }

    func requestPermissions() {
        errorMessage = nil

        SFSpeechRecognizer.requestAuthorization { [weak self] auth in
            guard let self = self else { return }
            DispatchQueue.main.async {
                switch auth {
                case .authorized:
                    self.requestMicrophonePermission()
                case .denied:
                    self.isAvailable = false
                    self.errorMessage = "Speech recognition permission was denied in Settings."
                case .restricted:
                    self.isAvailable = false
                    self.errorMessage = "Speech recognition is restricted on this device."
                case .notDetermined:
                    self.isAvailable = false
                    self.errorMessage = "Speech recognition permission not determined."
                @unknown default:
                    self.isAvailable = false
                    self.errorMessage = "Unknown speech permission state."
                }
            }
        }
    }

    func startRecording() {
        guard !isRecording else { return }
        errorMessage = nil

        guard let recognizer = speechRecognizer else {
            self.errorMessage = "Speech recognizer is unavailable for the selected locale."
            return
        }
        guard recognizer.isAvailable else {
            self.errorMessage = "Speech recognition service is currently unavailable. Please try again."
            return
        }

        resetRecognition()

        let audioSession = AVAudioSession.sharedInstance()
        var success = false
        
        // Try multiple configurations
        let configurations: [() throws -> Void] = [
            {
                // Primary configuration
                try audioSession.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
                try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
            },
            {
                // Alternative configuration 1
                try audioSession.setCategory(.record, mode: .measurement)
                try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
            },
            {
                // Alternative configuration 2
                try audioSession.setCategory(.playAndRecord, mode: .default)
                try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
            },
            {
                // Fallback configuration
                try audioSession.setCategory(.record)
                try audioSession.setActive(true, options: [])
            }
        ]
        
        for configuration in configurations {
            do {
                try configuration()
                success = true
                break
            } catch {
                continue
            }
        }
        
        if !success {
            self.errorMessage = "Failed to configure audio session with all available configurations. Please check your device's audio settings."
            self.isAvailable = false
            return
        }

        do {
            let request = SFSpeechAudioBufferRecognitionRequest()
            request.shouldReportPartialResults = true
            // Enable on-device if available (iOS 13+) for privacy/latency. It auto-falls back if unsupported.
            if #available(iOS 13.0, *) {
                request.requiresOnDeviceRecognition = false // set true if you want to force on-device when possible
            }
            self.recognitionRequest = request

            let inputNode = audioEngine.inputNode
            let recordingFormat = inputNode.outputFormat(forBus: 0)

            inputNode.removeTap(onBus: 0)
            inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { [weak self] buffer, _ in
                self?.recognitionRequest?.append(buffer)
            }

            audioEngine.prepare()
            try audioEngine.start()

            recognitionTask = recognizer.recognitionTask(with: request) { [weak self] result, error in
                guard let self = self else { return }

                if let result = result {
                    self.retryCount = 0
                    // Normalisasi transcript untuk menghilangkan whitespace dan case sensitivity
                    let normalizedTranscript = result.bestTranscription.formattedString
                        .trimmingCharacters(in: .whitespacesAndNewlines)
                        .lowercased()
                    
                    self.transcript = normalizedTranscript
                    
                    if result.isFinal {
                        let finalText = self.transcript
                        print("DEBUG: Final recognition: '\(finalText)'")
                        
                        self.stopRecording()
                        self.onFinalTranscript?(finalText)
                    }
                }

                if let error = error {
                    let nsError = error as NSError
                    if (nsError.domain == "kAFAssistantErrorDomain" || nsError.domain == "com.apple.Speech") && nsError.code == 203 && self.retryCount < self.maxRetryCount {
                        self.retryCount += 1
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                            self.restartRecording()
                        }
                    } else {
                        self.handleRecognitionError(nsError)
                        self.stopRecording()
                    }
                }
            }

            isRecording = true
        } catch {
            self.errorMessage = "Audio engine failed to start: \(error.localizedDescription)"
            self.cleanupAudio()
            return
        }
    }

    func stopRecording() {
        guard isRecording || recognitionTask != nil || audioEngine.isRunning else { return }

        recognitionRequest?.endAudio()
        audioEngine.inputNode.removeTap(onBus: 0)
        audioEngine.stop()

        if audioEngine.isRunning {
            audioEngine.stop()
        }

        self.cleanupAudio()
        resetRecognition(keepTranscript: true)
        isRecording = false
    }

    func clearTranscript() {
        transcript = ""
        errorMessage = nil
    }

    private func restartRecording() {
        stopRecording()
        
        errorMessage = nil
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.startRecording()
        }
    }

    private func requestMicrophonePermission() {
        AVAudioSession.sharedInstance().requestRecordPermission { [weak self] granted in
            guard let self = self else { return }
            DispatchQueue.main.async {
                if granted {
                    self.isAvailable = self.speechRecognizer?.isAvailable ?? false
                } else {
                    self.isAvailable = false
                    self.errorMessage = "Microphone permission was denied in Settings."
                }
            }
        }
    }

    private func resetRecognition(keepTranscript: Bool = false) {
        recognitionTask?.cancel()
        recognitionTask = nil

        recognitionRequest = nil

        if !keepTranscript {
            transcript = ""
        }
        
        retryCount = 0
    }

    private func cleanupAudio() {
        do {
            try AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
        } catch {
        }
    }

    private func handleRecognitionError(_ nsError: NSError) {
        if nsError.domain == "kAFAssistantErrorDomain" {
            switch nsError.code {
            case 203:
                errorMessage = "Speech service temporarily unavailable. Please check your internet connection and try again."
            case 216:
                errorMessage = "Speech service is busy. Please try again."
            default:
                errorMessage = "Speech service error (\(nsError.code)). Please try again."
            }
        } else if nsError.domain == "com.apple.Speech" {
            switch nsError.code {
            case 201:
                errorMessage = "Audio recording failed. Please check your microphone."
            case 203:
                errorMessage = "Speech recognition not available. Please check your network connection."
            default:
                errorMessage = nsError.localizedDescription
            }
        } else if nsError.domain == "SiriSpeechErrorDomain" {
            switch nsError.code {
            case 1:
                errorMessage = "Speech recognition service is temporarily unavailable. Please check your internet connection and try again."
            default:
                errorMessage = "Speech recognition error. Please try again."
            }
        } else {
            // Fallback
            errorMessage = nsError.localizedDescription
        }
    }
}

extension SpeechRecognizer: SFSpeechRecognizerDelegate {
    func speechRecognizer(_ speechRecognizer: SFSpeechRecognizer, availabilityDidChange available: Bool) {
        DispatchQueue.main.async {
            self.isAvailable = available
            if !available && self.isRecording {
                self.errorMessage = "Speech recognition became unavailable."
                self.stopRecording()
            }
        }
    }
}
