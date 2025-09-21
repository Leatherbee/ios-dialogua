//
//  QuizView.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import SwiftUI
import SwiftData

struct UniversalQuizView: View {
    @StateObject private var orchestrator: QuizViewModel
    @Environment(\.dismiss) private var dismiss
    
    init(levelId: UUID, context: ModelContext) {
        _orchestrator = StateObject(wrappedValue: QuizViewModel(levelId: levelId, context: context))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.background).ignoresSafeArea()
                
                VStack {
                    // Progress Bar
                    if orchestrator.currentQuizState == .inProgress {
                        QuizProgressView(
                            current: orchestrator.currentQuizIndex + 1,
                            total: orchestrator.quizzes.count
                        )
                        .padding()
                    }
                    
                    // Main Content
                    switch orchestrator.currentQuizState {
                    case .notStarted:
                        ProgressView("Memuat quiz...")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    case .inProgress:
                        if let currentQuiz = orchestrator.currentQuiz {
                            QuizContentRouter(quiz: currentQuiz, orchestrator: orchestrator)
                        }
                    case .completed:
                        QuizCompletedView(orchestrator: orchestrator)
                    case .error:
                        QuizErrorView()
                    }
                }
            }
        }
        .task {
            await orchestrator.loadQuizzes()
        }
        .sheet(isPresented: $orchestrator.showFeedback) {
            QuizFeedbackSheet(
                type: orchestrator.feedbackType,
                onDismiss: {
                    if orchestrator.feedbackType == .incorrect {
                        orchestrator.retryCurrentQuiz()
                    }
                },
                onContinue: {
                    orchestrator.proceedToNext()
                }
            )
            .interactiveDismissDisabled()
            .presentationBackground(
                orchestrator.feedbackType == .incorrect ?
                Color.wrong400 : Color.correct500
            )
            .presentationDetents([.height(180)])
        }
    }
}

// MARK: - Supporting Views

struct QuizProgressView: View {
    let current: Int
    let total: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Soal \(current) dari \(total)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
                Text("\(Int((Double(current) / Double(total)) * 100))%")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            ProgressView(value: Double(current), total: Double(total))
                .progressViewStyle(LinearProgressViewStyle(tint: .purple))
        }
    }
}

struct QuizStartView: View {
    @ObservedObject var orchestrator: QuizViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "brain.head.profile")
                .font(.system(size: 60))
                .foregroundColor(.purple)
            
            Text("Siap untuk Quiz?")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Total \(orchestrator.quizzes.count) soal menanti Anda")
                .font(.body)
                .foregroundColor(.secondary)
            
            Button("Mulai Quiz") {
                orchestrator.startQuiz()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding()
    }
}

struct QuizContentRouter: View {
    let quiz: Quizzes
    @ObservedObject var orchestrator: QuizViewModel
    
    var body: some View {
        let quizType = orchestrator.getQuizType(for: quiz)
        
        switch quizType {
        case .multipleChoice:
            MultipleChoiceQuizView(quiz: quiz, orchestrator: orchestrator)
        case .matchingItem:
            MatchingPairsQuizView(quiz: quiz, orchestrator: orchestrator)
        }
    }
}

struct QuizCompletedView: View {
    @ObservedObject var orchestrator: QuizViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 60))
                .foregroundColor(.green)
            
            Text("Quiz Selesai!")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Skor: \(orchestrator.score)/\(orchestrator.quizzes.count)")
                .font(.title3)
                .foregroundColor(.secondary)
            
            Button("Kembali ke Home") {
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding()
    }
}

struct QuizErrorView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 60))
                .foregroundColor(.red)
            
            Text("Terjadi Kesalahan")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Tidak dapat memuat quiz")
                .font(.body)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

struct QuizFeedbackSheet: View {
    let type: FeedbackType
    let onDismiss: () -> Void
    let onContinue: (() -> Void)?
    
    private var buttonBackgroundColor: Color {
        type == .correct ? Color.correct700 : Color.wrong700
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
            
            Button(action: {
                if type == .correct {
                    onContinue?() // Panggil onContinue untuk navigasi ke quiz selanjutnya
                } else {
                    onDismiss() // Panggil onDismiss untuk retry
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
