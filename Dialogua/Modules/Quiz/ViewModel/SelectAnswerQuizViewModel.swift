//
//  SelectAnswerQuizViewModel.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 10/09/25.
//


import Foundation

final class SelectAnswerQuizViewModel: ObservableObject {
    @Published private(set) var questions: [SelectAnswerQuestion] = []
    @Published private(set) var currentIndex: Int = 0
    
    @Published var selectedOptionId: UUID? = nil
    @Published private(set) var isLocked: Bool = false
    @Published private(set) var attempts: Int = 0
    @Published private(set) var correct: Int = 0
    
    var currentQuestion: SelectAnswerQuestion? {
        guard currentIndex >= 0 && currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }
    
    var isComplete: Bool {
        currentIndex >= questions.count
    }
    
    init(questions: [SelectAnswerQuestion]) {
        start(questions: questions)
    }
    
    func start(questions: [SelectAnswerQuestion]) {
        self.questions = questions.map { question in
            let shuffled = question.options.shuffled()
            let correctText = question.options.first { $0.id == question.correctOptionId }!.text
            let correctIdInShuffled = shuffled.first { $0.text == correctText }!.id
            
            return SelectAnswerQuestion(
                prompt: question.prompt,
                options: shuffled,
                correctOptionId: correctIdInShuffled
            )
        }
        
        currentIndex = 0
        selectedOptionId = nil
        isLocked = false
        attempts = 0
        correct = 0
    }
    
    func next() {
        guard !isComplete else { return }
        currentIndex += 1
        if isComplete {
            return
        }
        
        selectedOptionId = nil
        isLocked = false
    }
    
    func restart() {
        start(questions: questions)
    }
    
    func selectOption(withId id: UUID) {
        guard !isLocked else { return }
        selectedOptionId = id
        isLocked = true
        attempts += 1
        
        if id == currentQuestion?.correctOptionId {
            correct += 1
        }
    }
}
