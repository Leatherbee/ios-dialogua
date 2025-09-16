//
//  MissingWordQuizViewModel.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 10/09/25.
//

import Foundation

final class MultipleChoiceQuizViewModel: ObservableObject {
    @Published private(set) var questions: [MultipleChoiceWithImageQuestion] = []
    @Published private(set) var currentIndex: Int = 0
    
    @Published var selectedOptionId: UUID? = nil
    @Published var isChecked: Bool = false
    @Published var quizFinished: Bool = false
    
    @Published var isOptionSelected: Bool = false
    @Published private(set) var isLocked: Bool = false
    @Published private(set) var attempts: Int = 0
    @Published private(set) var correct: Int = 0
    
    var currentQuestion: MultipleChoiceWithImageQuestion? {
        guard currentIndex >= 0 && currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }
    
    var isComplete: Bool {
        currentIndex >= questions.count
    }
    
    init(questions: [MultipleChoiceWithImageQuestion]) {
        start(questions: questions)
    }
    
    func start(questions: [MultipleChoiceWithImageQuestion]) {
        self.questions = questions.map { question in
            let shuffled = question.options.shuffled()
            let correctText = question.options.first { $0.id == question.correctOptionId }!.text
            let correctIdInShuffled = shuffled.first { $0.text == correctText }!.id
            
            return MultipleChoiceWithImageQuestion(
                imageName: question.imageName,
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
        isChecked = false
    }
    
    func next() {
        guard !isComplete else { return }
        currentIndex += 1
        if isComplete {
            return
        }
        
        selectedOptionId = nil
        isLocked = false
        isChecked = false
    }
    
    func restart() {
        start(questions: questions)
    }
    
    func selectCorrectOption(withId id: UUID) {
        guard !isLocked else { return }
        selectedOptionId = id
        isOptionSelected = true
        isLocked = true
        attempts += 1
        
        if id == currentQuestion?.correctOptionId {
            correct += 1
        }
    }
    
    func selectOption(withId id: UUID) {
        selectedOptionId = id
    }
    
    func checkanswer() {
        guard let q = currentQuestion, let selectedId = selectedOptionId else { return }
        
        isChecked = true
        attempts += 1
        
        if selectedId == q.correctOptionId {
            correct += 1
        }
    }
}
