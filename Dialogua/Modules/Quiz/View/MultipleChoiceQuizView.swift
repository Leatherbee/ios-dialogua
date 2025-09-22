//
//  MultipleChoiceQuizView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//

import SwiftUI
import AVKit
import AVFoundation

struct MultipleChoiceQuizView: View {
    let quiz: Quizzes
    @ObservedObject var orchestrator: QuizViewModel
    @State private var selectedOptionId: UUID?
    @State private var isAnswerChecked: Bool = false
    
    var body: some View {
        VStack(spacing: 20) {
            // Question
            Text(quiz.question)
                .font(.title3)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            // Media (jika ada)
            if orchestrator.hasMedia(for: quiz),
               let mediaUrl = orchestrator.getMediaUrl(for: quiz) {
                MediaView(mediaUrl: mediaUrl)
            }
            
            // Options
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ForEach(quiz.options, id: \.id) { option in
                    OptionButton(
                        option: option,
                        isSelected: selectedOptionId == option.id,
                        isChecked: isAnswerChecked,
                        onTap: {
                            if !isAnswerChecked {
                                selectedOptionId = option.id
                            }
                        }
                    )
                }
            }
            .padding(.horizontal)
            
            Spacer()
            
            Button{
                checkAnswer()
            } label: {
                Text("Choose Answer")
                    .foregroundColor(selectedOptionId == nil || isAnswerChecked ? .black : Color.white)
                    .font(.body)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
            }
            .padding(.vertical, 18)
            .disabled(selectedOptionId == nil || isAnswerChecked)
            .frame(maxWidth: .infinity)
            .background(selectedOptionId == nil || isAnswerChecked ? Color.grey100 : Color.primary500)
            .cornerRadius(16)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.background)
        .onAppear {
            resetState()
            configureAudioSession()
        }
        .onChange(of: quiz.id) { _, _ in
            // Reset state ketika quiz berubah
            resetState()
        }
        .onChange(of: orchestrator.showFeedback) { _, newValue in
            // Reset state ketika feedback disembunyikan (untuk retry)
            if !newValue && orchestrator.feedbackType == .incorrect {
                resetState()
            }
        }
        .onChange(of: orchestrator.shouldResetQuizState) { _, _ in
            resetState()
        }
    }
    
    private func checkAnswer() {
        guard let selectedId = selectedOptionId else { return }
        
        isAnswerChecked = true
        
        let selectedOption = quiz.options.first { $0.id == selectedId }
        let isCorrect = selectedOption?.isCorrect ?? false
        
        orchestrator.submitAnswer(isCorrect: isCorrect)
    }
    
    private func resetState() {
        selectedOptionId = nil
        isAnswerChecked = false
    }
}

struct MediaView: View {
    let mediaUrl: String
    @State private var player: AVPlayer?
    
    var body: some View {
        if isVideoFile(mediaUrl) {
            VideoPlayer(player: player)
                .frame(maxHeight: 250)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .onAppear {
                    if player == nil {
                        player = AVPlayer(url: URL(string: mediaUrl)!)
                        player?.play()
                    }
                }
                .onDisappear {
                    player?.pause()
                    player = nil
                }
        } else {
            AsyncImage(url: URL(string: mediaUrl)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } placeholder: {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: 200)
            }
            .frame(maxHeight: 250)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    
    private func isVideoFile(_ url: String) -> Bool {
        let videoExtensions = ["mp4", "mov", "avi", "mkv", "webm", "m4v"]
        let lowercaseUrl = url.lowercased()
        return videoExtensions.contains { lowercaseUrl.hasSuffix($0) }
    }
}

struct OptionButton: View {
    let option: Options
    let isSelected: Bool
    let isChecked: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                // Option Media (jika ada)
                if let mediaUrl = option.media {
                    AsyncImage(url: URL(string: mediaUrl)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    } placeholder: {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 60)
                    }
                    .frame(height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                
                // Option Text
                Text(option.optionText)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(textColor)
            }
            .padding()
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .disabled(isChecked)
    }
    
    private var backgroundColor: Color {
        if isChecked && isSelected {
            // Hanya tampilkan feedback untuk option yang dipilih
            return option.isCorrect ? Color.secondary500 : Color.wrong100
        } else if isSelected && !isChecked {
            return Color.secondary500
        }
        return .white
    }
    
    private var borderColor: Color {
        if isChecked && isSelected {
            // Hanya tampilkan feedback untuk option yang dipilih
            return option.isCorrect ? .green : .red
        } else if isSelected && !isChecked {
            return .purple
        }
        return .gray.opacity(0.3)
    }
    
    private var textColor: Color {
        if isChecked && isSelected {
            // Hanya tampilkan feedback untuk option yang dipilih
            return option.isCorrect ? Color.black : Color.black
        } else if isSelected && !isChecked {
            return Color.black
        }
        return .primary
    }
}

func configureAudioSession() {
    do {
        try AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback, options: [.duckOthers])
        try AVAudioSession.sharedInstance().setActive(true)
        print("Audio session configured successfully")
    } catch {
        print("Failed to configure audio session: \(error.localizedDescription)")
    }
}
