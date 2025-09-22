//
//  QuizViewModel.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//
//

import Foundation
import SwiftData

@MainActor
class QuizViewModel: ObservableObject {
    @Published var currentQuizIndex: Int = 0
    @Published var quizzes: [Quizzes] = []
    @Published var currentQuizState: QuizState = .notStarted
    @Published var score: Int = 0
    @Published var attempts: Int = 0
    @Published var showFeedback: Bool = false
    @Published var feedbackType: FeedbackType = .correct
    @Published var shouldResetQuizState: Bool = false
    
    private let levelId: UUID
    private let context: ModelContext
    let levelNumber: Int
    
    var currentQuiz: Quizzes? {
        guard currentQuizIndex < quizzes.count else { return nil }
        return quizzes[currentQuizIndex]
    }
    
    var hasNextQuiz: Bool {
        currentQuizIndex < quizzes.count - 1
    }
    
    var isCompleted: Bool {
        currentQuizIndex >= quizzes.count
    }

    init(levelId: UUID, context: ModelContext, levelNumber: Int) {
        self.levelId = levelId
        self.context = context
        self.levelNumber = levelNumber
    }
    
    // MARK: - Quiz Management
    
    func loadQuizzes() async {
        do {
            let descriptor = FetchDescriptor<Level>(
                predicate: #Predicate<Level> { $0.id == levelId }
            )
            
            if let level = try context.fetch(descriptor).first {
                self.quizzes = level.quizzes.sorted { quiz1, quiz2 in
                    quiz1.title.localizedCaseInsensitiveCompare(quiz2.title) == .orderedAscending
                }
                if !self.quizzes.isEmpty {
                    self.currentQuizIndex = 0
                    self.currentQuizState = .inProgress
                    self.score = 0
                    self.attempts = 0
                } else {
                    self.currentQuizState = .error
                }
            }
        } catch {
            print("❌ Error loading quizzes: \(error)")
            self.currentQuizState = .error
        }
    }

    func startQuiz() {
        guard !quizzes.isEmpty else { return }
        currentQuizIndex = 0
        currentQuizState = .inProgress
        score = 0
        attempts = 0
    }
    
    func submitAnswer(isCorrect: Bool) {
        attempts += 1
        
        if isCorrect {
            score += 1
            feedbackType = .correct
            showFeedback = true
            
            // Hapus auto proceed, biarkan user yang memutuskan dengan menekan button
            // DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            //     self.proceedToNext()
            // }
        } else {
            feedbackType = .incorrect
            showFeedback = true
            
            // Untuk jawaban salah, user bisa retry
            // Tidak perlu auto dismiss, biarkan user menekan button
        }
    }

    func proceedToNext() {
        showFeedback = false
        
        if hasNextQuiz {
            currentQuizIndex += 1
        } else {
            currentQuizState = .completed
        }
    }
    
    func retryCurrentQuiz() {
        showFeedback = false
        shouldResetQuizState.toggle()
    }
    
    
    func getQuizType(for quiz: Quizzes) -> QuizTypes {
        // Perbaiki mapping berdasarkan nilai yang tersimpan di database
        let quizTypeString = quiz.quizType.lowercased()
        
        if quizTypeString.contains("multiple") || quizTypeString == "multiplechoice" {
            return .multipleChoice
        } else if quizTypeString.contains("matching") || quizTypeString == "matchingpairs" {
            return .matchingItem
        }
        
        // Debug: print quiz type untuk troubleshooting
        print("🔍 Quiz type for '\(quiz.title)': '\(quiz.quizType)'")
        
        return .multipleChoice // default
    }
    
    func hasMedia(for quiz: Quizzes) -> Bool {
        return !quiz.media.isEmpty
    }
    
    func getMediaUrl(for quiz: Quizzes) -> String? {
        return quiz.media.first?.url
    }
    
    func hasOptionsWithMedia(for quiz: Quizzes) -> Bool {
        return quiz.options.contains { $0.media != nil }
    }
}

// MARK: - Enums

enum QuizState {
    case notStarted
    case inProgress
    case completed
    case error
}

enum FeedbackType {
    case correct
    case incorrect
}

// MARK: - QuizType enum untuk routing
enum QuizTypes {
    case multipleChoice
    case matchingItem
}
