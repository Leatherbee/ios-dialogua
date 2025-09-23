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
    
    init(roleplayId: UUID, levelNumber: Int) {
        _viewModel = StateObject(wrappedValue: RoleplayViewModel(roleplayId: roleplayId, levelNumber: levelNumber))
    }
    
    var body: some View {
        ZStack {
            VStack {
                
                switch viewModel.state {
                case .loading:
                    ProgressView("Memuat roleplay...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    
                case .npcTurn, .userTurn:
                    // 🔥 Implementasi RoleplayNew
                    RoleplayNew(
                        player: viewModel.player,
                        message: viewModel.expectedUserResponse,
                        isUserTurn: viewModel.state == .userTurn,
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
                        }
                    )
                    
                case .completed:
                    QuizCompleteView(levelNumber: viewModel.levelNumber)
                    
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
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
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
            .presentationBackground(
                viewModel.feedbackType == .incorrect ?
                Color.wrong400 : Color.correct500
            )
            .presentationDetents([.medium])
        }
        
        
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
    //    RoleplayView(roleplayId: UUID())
} 
