//
//  SentencePair.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 10/09/25.
//

import Foundation

/**
 Model Data for Image Quiz
 */
struct MultipleChoiceWithImageOption: Identifiable {
    let id: UUID = UUID()
    let text: String
}

struct MultipleChoiceWithImageQuestion: Identifiable {
    let id: UUID = UUID()
    let imageName: String
    let prompt: String
    let options: [MultipleChoiceWithImageOption]
    let correctOptionId: UUID
}

/**
 Model Data for Video Quiz
 */
struct MultipleChoiceWithVideoOption: Identifiable {
    let id: UUID = UUID()
    let text: String
}

struct MultipleChoiceWithVideoQuestion: Identifiable {
    let id: UUID = UUID()
    let videoName: String
    let prompt: String
    let options: [MultipleChoiceWithVideoOption]
    let correctOptionId: UUID
}

extension MultipleChoiceWithImageQuestion {
    
    /**
     Dummy Data for Image (Level 1 Part 1)
     */
    static var dummyQuestions: MultipleChoiceWithImageQuestion {
        let options = [
            MultipleChoiceWithImageOption(text: "Selamat pagi"),
            MultipleChoiceWithImageOption(text: "Selamat siang"),
            MultipleChoiceWithImageOption(text: "Selamat sore"),
            MultipleChoiceWithImageOption(text: "Selamat malam")
        ]
        
        let questions = MultipleChoiceWithImageQuestion(
            imageName: "mc-quiz-assetone",
            prompt: "Pilih sapaaan yang tepat",
            options: options,
            correctOptionId: options[0].id
        )

        return questions
    }
}

extension MultipleChoiceWithVideoQuestion {
    /**
     Dummy Data for Video (Level 1 Part 2)
     */
    static var dummyVideoQuestions: MultipleChoiceWithVideoQuestion {
        let options = [
            MultipleChoiceWithVideoOption(text: "My name is Tiara. I am from Batam"),
            MultipleChoiceWithVideoOption(text: "My name is Tiara. I live in Jakarta"),
            MultipleChoiceWithVideoOption(text: "My name is Tiara. I am a student"),
            MultipleChoiceWithVideoOption(text: "My name is Tiara. I am from Bengkong")
        ]
        
        let questions = MultipleChoiceWithVideoQuestion(
            videoName: "mc-quiz-assetone",
            prompt: "Artikan yang dikatakan orang tersebut?",
            options: options,
            correctOptionId: options[0].id
        )
        
        return questions
    }
}
