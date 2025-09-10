//
//  SentencePair.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 10/09/25.
//

import Foundation

struct Option: Identifiable {
    let id: UUID = UUID()
    let text: String
}

struct Question: Identifiable {
    let id: UUID = UUID()
    let prompt: String
    let options: [Option]
    let correctOptionId: UUID
}

extension Question {
    static var dummyQuestions: [Question] {
        let options1 = [
            Option(text: "Apa"),
            Option(text: "Di mana"),
            Option(text: "Siapa"),
            Option(text: "Ke mana")
        ]
        let q1 = Question(
            prompt: "Selamat datang di Indonesia. Nama saya Yudha. Nama kamu _____?.",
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
