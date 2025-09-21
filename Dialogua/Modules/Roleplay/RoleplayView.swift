//
//  RoleplayView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 22/09/25.
//

import SwiftUI
import AVKit

struct RoleplayView: View {
    @StateObject private var viewModel: RoleplayViewModel
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var isRecording = false
    @StateObject private var speechRecognizer = SpeechRecognizer()
    
    init(roleplayId: UUID) {
        _viewModel = StateObject(wrappedValue: RoleplayViewModel(roleplayId: roleplayId))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.background).ignoresSafeArea()
                
                VStack {
                    switch viewModel.state {
                    case .loading:
                        ProgressView("Memuat roleplay...")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        
                    case .intro:
                        if viewModel.isShowingIntro {
                            RoleplayIntroView {
                                viewModel.startRoleplay()
                            }
                        }
                        
                    case .npcTurn:
                        if let player = viewModel.player, let currentTurn = viewModel.currentTurn {
                            RoleplayNpcTurnView(player: player, message: currentTurn.message)
                        }
                        
                    case .userTurn:
                        RoleplayUserTurnView(
                            message: viewModel.expectedUserResponse,
                            isRecording: $isRecording,
                            onRecord: {
                                print("DEBUG: onRecord called")
                                isRecording = true
                                speechRecognizer.clearTranscript()
                                speechRecognizer.startRecording()
                            },
                            onStopRecord: {
                                print("DEBUG: onStopRecord called")
                                isRecording = false
                                speechRecognizer.stopRecording()
                                
                                // Tunggu sebentar untuk memastikan transcript final sudah diterima
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                    let recognizedText = speechRecognizer.transcript
                                        .trimmingCharacters(in: .whitespacesAndNewlines)
                                    
                                    print("DEBUG: Final recognized text: '\(recognizedText)'")
                                    print("DEBUG: Transcript length: \(recognizedText.count)")
                                    
                                    // Remove minimum length check - send any non-empty transcript
                                    if !recognizedText.isEmpty {
                                        Task {
                                            await viewModel.sendUserSpeech(message: recognizedText)
                                        }
                                    } else {
                                        print("DEBUG: Empty transcript, not sending to server")
                                        // Reset state to allow retry
                                        viewModel.retryCurrentTurn()
                                    }
                                }
                            },
                            onCancel: {
                                print("DEBUG: onCancel called")
                                isRecording = false
                                speechRecognizer.stopRecording()
                                
                                // Clear transcript immediately and don't wait for final recognition
                                DispatchQueue.main.async {
                                    speechRecognizer.clearTranscript()
                                    print("DEBUG: Recording canceled, transcript cleared")
                                }
                            }
                        )
                        
                    case .completed:
                        RoleplayCompletedView {
                            dismiss()
                        }
                        
                    case .error:
                        VStack {
                            Text("Terjadi kesalahan")
                                .font(.title2)
                            Button("Coba Lagi") {
                                Task {
                                    await viewModel.loadRoleplay(context: modelContext)
                                }
                            }
                        }
                    }
                }
            }
        }
        .task {
            await viewModel.loadRoleplay(context: modelContext)
        }
        
        .sheet(isPresented: $viewModel.showFeedback) {
            RoleplayFeedbackSheet(
                type: viewModel.feedbackType,
                feedback: viewModel.feedback,
                onDismiss: {
                    viewModel.showFeedback = false
                    if viewModel.isMatched {
                        viewModel.proceedToNextTurn()
                    } else {
                        viewModel.retryCurrentTurn()
                    }
                },
                onContinue: {
                    viewModel.showFeedback = false
                    if viewModel.isMatched {
                        viewModel.proceedToNextTurn()
                    } else {
                        viewModel.retryCurrentTurn()
                    }
                }
            )
        }
        .navigationBarHidden(true)
    }
}

// ... existing code ...

// Tampilan intro roleplay
struct RoleplayIntroView: View {
    var onStart: () -> Void
    
    var body: some View {
        RoleplayModalComponent(onDismiss: onStart)
    }
}

// Tampilan untuk NPC turn
struct RoleplayNpcTurnView: View {
    let player: AVPlayer
    let message: String
    
    var body: some View {
        VStack(spacing: 20) {
            // Video player
            VideoPlayer(player: player)
                .frame(height: 300)
                .cornerRadius(12)
                .padding(.horizontal)
            
            // Pesan NPC
            Text(message)
                .font(.title3)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
                .padding(.horizontal)
            
            Spacer()
        }
        .padding(.top, 20)
    }
}

struct RoleplayUserTurnView: View {
    let message: String
    @Binding var isRecording: Bool
    var onRecord: () -> Void
    var onStopRecord: () -> Void
    var onCancel: (() -> Void)? = nil
    
    @State private var recordingStartTime: Date?
    @State private var recordingDuration: TimeInterval = 0
    @State private var dragOffset: CGSize = .zero
    @State private var isDraggedToCancel = false
    @State private var timer: Timer?
    @State private var isCanceled = false // Track if recording was canceled
    
    private let maxRecordingDuration: TimeInterval = 30.0
    private let cancelThreshold: CGFloat = 100
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Text("Try saying the sentence below!")
                .font(.headline)
                .padding(.bottom, 10)
            
            // Pesan yang harus diucapkan user
            Text("\"\(message)\"")
                .font(.title3)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
                .padding(.horizontal)
            
            Spacer()
            
            // Recording duration indicator
            if isRecording {
                VStack(spacing: 8) {
                    Text("Recording...")
                        .font(.caption)
                        .foregroundColor(.red)
                    
                    Text(String(format: "%.1fs", recordingDuration))
                        .font(.caption2)
                        .foregroundColor(.gray)
                    
                    // Progress bar
                    ProgressView(value: recordingDuration, total: maxRecordingDuration)
                        .progressViewStyle(LinearProgressViewStyle(tint: .red))
                        .frame(width: 100)
                }
                .padding(.bottom, 10)
            }
            
            // Cancel hint area
            if isRecording && dragOffset.height < -50 {
                VStack {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 30))
                        .foregroundColor(.red)
                    Text("Release to cancel")
                        .font(.caption)
                        .foregroundColor(.red)
                }
                .padding(.bottom, 20)
                .opacity(isDraggedToCancel ? 1.0 : 0.7)
            }
            
            // Tombol rekam dengan hold-to-talk
            ZStack {
                Circle()
                    .fill(isRecording ? Color.red : Color(red: 0.05, green: 0.31, blue: 0.31))
                    .frame(width: 80, height: 80)
                    .scaleEffect(isRecording ? 1.2 : 1.0)
                    .opacity(isRecording ? 0.8 : 1.0)
                    .animation(.easeInOut(duration: 0.6).repeatForever(autoreverses: true), value: isRecording)
                
                Image(systemName: "mic.fill")
                    .font(.system(size: 30))
                    .foregroundColor(.white)
                    .scaleEffect(isRecording ? 1.1 : 1.0)
            }
            .offset(dragOffset)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        if !isRecording {
                            // Start recording on first touch
                            startRecording()
                        }
                        
                        dragOffset = value.translation
                        isDraggedToCancel = value.translation.height < -cancelThreshold
                    }
                    .onEnded { value in
                        withAnimation(.spring()) {
                            dragOffset = .zero
                        }
                        
                        if isRecording {
                            if value.translation.height < -cancelThreshold {
                                // Cancel recording
                                cancelRecording()
                            } else {
                                // Stop and send recording
                                stopRecording()
                            }
                        }
                    }
            )
            .padding(.bottom, 20)
            
            Text(isRecording ?
                 (isDraggedToCancel ? "Release to cancel" : "Hold to speak, drag up to cancel") :
                 "Hold to record")
                .font(.caption)
                .foregroundColor(.gray)
                .padding(.bottom, 40)
                .multilineTextAlignment(.center)
        }
        .onDisappear {
            stopTimer()
        }
    }
    
    private func startRecording() {
        guard !isRecording else { return }
        
        print("DEBUG: Starting recording...")
        isCanceled = false // Reset cancel flag
        recordingStartTime = Date()
        recordingDuration = 0
        onRecord()
        
        // Start timer for duration tracking
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            if let startTime = recordingStartTime {
                recordingDuration = Date().timeIntervalSince(startTime)
                
                // Auto-stop after max duration
                if recordingDuration >= maxRecordingDuration {
                    stopRecording()
                }
            }
        }
    }
    
    private func stopRecording() {
        guard isRecording && !isCanceled else { return }
        
        print("DEBUG: Stopping recording after \(recordingDuration)s")
        stopTimer()
        
        // Remove minimum duration check - send any recording
        onStopRecord()
    }
    
    private func cancelRecording() {
        guard isRecording else { return }
        
        print("DEBUG: Canceling recording")
        isCanceled = true // Set cancel flag
        stopTimer()
        onCancel?()
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
        recordingStartTime = nil
        recordingDuration = 0
    }
}

// Tampilan setelah roleplay selesai
struct RoleplayCompletedView: View {
    var onDismiss: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)
            
            Text("Roleplay Completed!")
                .font(.title)
                .fontWeight(.bold)
            
            Text("You've successfully completed this roleplay session.")
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Button(action: onDismiss) {
                Text("Back to Home")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 0.05, green: 0.31, blue: 0.31))
                    .cornerRadius(12)
                    .padding(.horizontal)
            }
            .padding(.top, 20)
        }
        .padding()
    }
}

// Sheet feedback
struct RoleplayFeedbackSheet: View {
    let type: FeedbackType
    let feedback: String
    let onDismiss: () -> Void
    let onContinue: (() -> Void)?
    
    private var buttonBackgroundColor: Color {
        type == .correct ? Color.green : Color.red
    }
    
    private var buttonText: String {
        type == .correct ? "Continue" : "Try Again"
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Image(systemName: type == .correct ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.system(size: 41))
                    .foregroundStyle(.white)
                
                Text(type == .correct ? "Benar!" : "Salah!")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .fontWeight(.bold)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom, 10)
            
            Text(feedback)
                .font(.subheadline)
                .foregroundColor(.white)
                .padding(.bottom, 10)
            
            Button(action: {
                if type == .correct {
                    onContinue?()
                } else {
                    onDismiss()
                }
            }) {
                Text(buttonText)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(buttonBackgroundColor)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
        }
        .padding()
        .frame(minHeight: 140)
    }
}

#Preview {
    RoleplayView(roleplayId: UUID())
}
