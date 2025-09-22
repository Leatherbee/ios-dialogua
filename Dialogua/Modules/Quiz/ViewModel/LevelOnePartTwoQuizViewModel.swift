////
////  LevelOnePartTwoQuizViewModel.swift
////  Dialogua
////
////  Created by Pramuditha Muhammad Ikhwan on 17/09/25.
////
//
//import Foundation
//
//final class LevelOnePartTwoQuizViewModel: ObservableObject {
//    @Published private(set) var question: MultipleChoiceWithVideoQuestion
//    
//    @Published var selectedOptionId: UUID? = nil
//    @Published var isChecked: Bool = false
//    @Published var correctSelected: Bool = false
//    @Published var wrongAnswers: Set<UUID> = []
//    @Published var attempts: Int = 0
//    @Published var correct: Int = 0
//    
//    init(question: MultipleChoiceWithVideoQuestion) {
//        self.question = question
//        start(question: question)
//    }
//    
//    func start(question: MultipleChoiceWithVideoQuestion) {
//        let shuffledOptions = question.options.shuffled()
//        
//        let correctText = question.options.first { $0.id == question.correctOptionId }!.text
//        let correctIdInShuffled = shuffledOptions.first { $0.text == correctText }!.id
//        
//        self.question = MultipleChoiceWithVideoQuestion(
//            videoName: question.videoName,
//            prompt: question.prompt,
//            options: shuffledOptions,
//            correctOptionId: correctIdInShuffled
//        )
//        
//        selectedOptionId = nil
//        isChecked = false
//        correctSelected = false
//        wrongAnswers.removeAll()
//        attempts = 0
//        correct = 0
//    }
//    
//    func selectOption(withId id: UUID) {
//        guard !isChecked else { return }
//        selectedOptionId = id
//    }
//    
//    func checkAnswer() {
//        guard let selectedId = selectedOptionId, !isChecked else { return }
//        
//        isChecked = true
//        attempts += 1
//        
//        if selectedId == question.correctOptionId {
//            correctSelected = true
//            correct += 1
//        } else {
//            wrongAnswers.insert(selectedId)
//        }
//    }
//    
//    func retry() {
//        selectedOptionId = nil
//        isChecked = false
//        correctSelected = false
//        wrongAnswers.removeAll()
//    }
//}
