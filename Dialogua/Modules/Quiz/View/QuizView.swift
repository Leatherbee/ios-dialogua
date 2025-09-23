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
    
    init(levelId: UUID, context: ModelContext, levelNumber: Int) {
        _orchestrator = StateObject(wrappedValue: QuizViewModel(levelId: levelId, context: context, levelNumber: levelNumber))
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(.background).ignoresSafeArea()
                
                VStack {
                    if orchestrator.currentQuizState == .inProgress {
                        QuizProgressView(
                            current: orchestrator.currentQuizIndex + 1,
                            total: orchestrator.quizzes.count
                        )
                        .padding()
                    }
                    
                    switch orchestrator.currentQuizState {
                    case .notStarted:
                        ProgressView("Memuat quiz...")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    case .inProgress:
                        if let currentQuiz = orchestrator.currentQuiz {
                            QuizContentRouter(quiz: currentQuiz, orchestrator: orchestrator)
                        }
                    case .completed:
                        QuizCompleteView(levelNumber: orchestrator.levelNumber)
                    case .error:
                        QuizErrorView()
                    }
                }
            }
        }
        .navigationTitle("Level \(orchestrator.levelNumber)")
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
    private var progressFraction: CGFloat {
        total > 0 ? CGFloat(current) / CGFloat(total) : 0
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            GeometryReader{ geo in
                ZStack(alignment: .leading){
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.grey100)
                        .frame(height: 9)
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.primary500)
                        .frame(width: geo.size.width * progressFraction, height: 10)
                }.frame(maxWidth: .infinity)
            }.frame(width: 205, height: 10)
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
