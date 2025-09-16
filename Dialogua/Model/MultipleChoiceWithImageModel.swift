//
//  SentencePair.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 10/09/25.
//

import Foundation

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

extension MultipleChoiceWithImageQuestion {
    static var dummyQuestions: [MultipleChoiceWithImageQuestion] {
        let options1 = [
            MultipleChoiceWithImageOption(text: "Selamat pagi"),
            MultipleChoiceWithImageOption(text: "Selamat siang"),
            MultipleChoiceWithImageOption(text: "Selamat sore"),
            MultipleChoiceWithImageOption(text: "Selamat malam")
        ]
        let q1 = MultipleChoiceWithImageQuestion(
            imageName: "mc-quiz-assetone",
            prompt: "Pilih sapaaan yang tepat",
            options: options1,
            correctOptionId: options1[0].id
        )

//        let options2 = [
//            Option(text: "am"),
//            Option(text: "is"),
//            Option(text: "are")
//        ]
//        let q2 = Question(
//            prompt: "I ______ a student.",
//            options: options2,
//            correctOptionId: options2[0].id
//        )
//
//        let options3 = [
//            Option(text: "pagi"),
//            Option(text: "siang"),
//            Option(text: "malam")
//        ]
//        let q3 = Question(
//            prompt: "Selamat ______!",
//            options: options3,
//            correctOptionId: options3[2].id
//        )

        return [q1]
    }
}
