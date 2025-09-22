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
                    // Back button - hanya ikon tanpa teks
                    if viewModel.state != .loading {
                        HStack {
                            Button(action: {
                                dismiss()
                            }) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 20, weight: .medium))
                                    .foregroundColor(.primary)
                                    .frame(width: 40, height: 40)
                                    .background(Color(.systemBackground))
                                    .clipShape(Circle())
                                    .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
                            }
                            .padding(.leading, 20)
                            
                            Spacer()
                        }
                        .padding(.top, 10)
                        .zIndex(1)
                    }
                    
                    // Main content
                    switch viewModel.state {
                    case .loading:
                        ProgressView("Memuat roleplay...")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        
                    case .npcTurn:
                        if let player = viewModel.player, let currentTurn = viewModel.currentTurn {
                            RoleplayNpcTurnView(
                                player: player,
                                message: currentTurn.message,
                                showIntro: viewModel.isShowingIntro,
                                onDismissIntro: {
                                    viewModel.dismissIntro()
                                }
                            )
                        }
                        
                    case .userTurn:
                        RoleplayUserTurnView(
                            message: viewModel.expectedUserResponse,
                            player: viewModel.player,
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
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                    let recognizedText = speechRecognizer.transcript
                                        .trimmingCharacters(in: .whitespacesAndNewlines)
                                    
                                    print("DEBUG: Final recognized text: '\(recognizedText)'")
                                    print("DEBUG: Transcript length: \(recognizedText.count)")
                                    
                                    if !recognizedText.isEmpty {
                                        Task {
                                            await viewModel.sendUserSpeech(message: recognizedText)
                                        }
                                    } else {
                                        print("DEBUG: Empty transcript, not sending to server")
                                        viewModel.retryCurrentTurn()
                                    }
                                }
                            },
                            onCancel: {
                                print("DEBUG: onCancel called")
                                isRecording = false
                                speechRecognizer.stopRecording()
                                
                                DispatchQueue.main.async {
                                    speechRecognizer.clearTranscript()
                                    print("DEBUG: Recording canceled, transcript cleared")
                                }
                            }
                        )
                        
                    case .completed:
                        QuizCompleteView()
                        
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
            .presentationDetents([.medium])
        }
        .navigationBarHidden(true)
    }
}

//struct RoleplayIntroView: View {
//    var onStart: () -> Void
//    
//    var body: some View {
//        RoleplayModalComponent(onDismiss: onStart)
//    }
//}

struct RoleplayNpcTurnView: View {
    let player: AVPlayer
    let message: String
    let showIntro: Bool
    let onDismissIntro: () -> Void
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea(.all)
            
            GeometryReader { geometry in
                ZStack {
                    VideoPlayer(player: player)
                        .aspectRatio(contentMode: .fill)
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .clipped()
                        .onAppear {
                            // Jika popup masih ditampilkan, pause video dan seek ke awal
                            if showIntro {
                                player.pause()
                                player.seek(to: .zero)
                            }
                        }
                    
                    VStack {
                        Spacer()
                        
                        // Bottom overlay dengan message - hanya tampil jika popup tidak ada
                        if !showIntro {
                            VStack(spacing: 20) {
                                Text(message)
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(.white)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 16)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(Color.black.opacity(0.6))
                                    )
                                    .padding(.horizontal, 20)
                                
                                // Loading indicator atau instruksi
                                Text("Listen to the NPC...")
                                    .font(.system(size: 16))
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            .padding(.bottom, max(geometry.safeAreaInsets.bottom + 30, 50))
                        }
                    }
                    
                    // Popup intro overlay
                    if showIntro {
                        Color.black.opacity(0.7)
                            .ignoresSafeArea(.all)
                        
                        RoleplayModalComponent(onDismiss: onDismissIntro)
                    }
                }
            }
        }
        .ignoresSafeArea(.all)
    }
}


struct RoleplayUserTurnView: View {
    let message: String
    let player: AVPlayer?
    @Binding var isRecording: Bool
    var onRecord: () -> Void
    var onStopRecord: () -> Void
    var onCancel: (() -> Void)? = nil
    
    @State private var recordingStartTime: Date?
    @State private var recordingDuration: TimeInterval = 0
    @State private var dragOffset: CGSize = .zero
    @State private var isDraggedToCancel = false
    @State private var timer: Timer?
    @State private var isCanceled = false
    
    private let maxRecordingDuration: TimeInterval = 30.0
    private let cancelThreshold: CGFloat = 100
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea(.all)
            
            GeometryReader { geometry in
                ZStack {
                    if let player = player {
                        VideoPlayer(player: player)
                            .aspectRatio(contentMode: .fill)
                            .frame(width: geometry.size.width, height: geometry.size.height)
                            .clipped()
                            .onAppear {
                                player.pause()
                                if let duration = player.currentItem?.duration {
                                    player.seek(to: duration)
                                }
                            }
                    } else {
                        Rectangle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                        
                        VStack {
                            Image(systemName: "person.circle.fill")
                                .font(.system(size: 120))
                                .foregroundColor(.white.opacity(0.6))
                            Text("NPC")
                                .font(.title)
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    VStack {
                        
                        Spacer()
                        
                        VStack(spacing: 20) {
                            Text("Try saying the sentence below!")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                            
                            Text("\"\(message)\"")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.black.opacity(0.6))
                                )
                                .padding(.horizontal, 20)
                            
                            if isRecording {
                                VStack(spacing: 12) {
                                    HStack(spacing: 8) {
                                        Circle()
                                            .fill(Color.red)
                                            .frame(width: 8, height: 8)
                                            .scaleEffect(isRecording ? 1.2 : 0.8)
                                            .animation(.easeInOut(duration: 0.6).repeatForever(autoreverses: true), value: isRecording)
                                        
                                        Text("Recording...")
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(.white)
                                    }
                                    
                                    Text(String(format: "%.1fs", recordingDuration))
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundColor(.white.opacity(0.8))
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.black.opacity(0.6))
                                )
                            }
                            
                            if isRecording && isDraggedToCancel {
                                VStack(spacing: 8) {
                                    Image(systemName: "xmark.circle.fill")
                                        .font(.system(size: 30))
                                        .foregroundColor(.red)
                                    Text("Release to cancel")
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(.red)
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.black.opacity(0.6))
                                )
                            }
                            
                            VStack(spacing: 12) {
                                ZStack {
                                    if isRecording {
                                        Circle()
                                            .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                            .frame(width: 100, height: 100)
                                            .scaleEffect(isRecording ? 1.3 : 1.0)
                                            .opacity(isRecording ? 0 : 1)
                                            .animation(.easeOut(duration: 1.0).repeatForever(autoreverses: false), value: isRecording)
                                    }
                                    
                                    Circle()
                                        .fill(isRecording ? Color.red : Color.white)
                                        .frame(width: 80, height: 80)
                                        .scaleEffect(isRecording ? 1.1 : 1.0)
                                        .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 4)
                                    
                                    Image(systemName: "mic.fill")
                                        .font(.system(size: 32))
                                        .foregroundColor(isRecording ? .white : .black)
                                }
                                .offset(dragOffset)
                                .gesture(
                                    DragGesture(minimumDistance: 0)
                                        .onChanged { value in
                                            if !isRecording {
                                                startRecording()
                                            }
                                            
                                            dragOffset = value.translation
                                            isDraggedToCancel = value.translation.height < -cancelThreshold
                                        }
                                        .onEnded { value in
                                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                                dragOffset = .zero
                                            }
                                            
                                            if isRecording {
                                                if value.translation.height < -cancelThreshold {
                                                    cancelRecording()
                                                } else {
                                                    stopRecording()
                                                }
                                            }
                                        }
                                )
                                
                                Text("Hold to speak!")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.white)
                                
                                if isRecording && !isDraggedToCancel {
                                    Text("Drag up to cancel")
                                        .font(.system(size: 12))
                                        .foregroundColor(.white.opacity(0.7))
                                }
                            }
                        }
                        .padding(.bottom, max(geometry.safeAreaInsets.bottom + 20, 40))
                    }
                }
                .frame(width: geometry.size.width, height: geometry.size.height)
            }
        }
        .ignoresSafeArea(.all)
        .onDisappear {
            stopTimer()
        }
    }
    
    private func startRecording() {
        guard !isRecording else { return }
        
        print("DEBUG: Starting recording...")
        isCanceled = false
        recordingStartTime = Date()
        recordingDuration = 0
        onRecord()
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            if let startTime = recordingStartTime {
                recordingDuration = Date().timeIntervalSince(startTime)
                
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
        
        onStopRecord()
    }
    
    private func cancelRecording() {
        guard isRecording else { return }
        
        print("DEBUG: Canceling recording")
        isCanceled = true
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

extension Color {
    static let reelsBackground = Color.black
    static let reelsOverlay = Color.black.opacity(0.4)
    static let reelsText = Color.white
    static let reelsAccent = Color.white
}

#Preview {
    RoleplayView(roleplayId: UUID())
}
