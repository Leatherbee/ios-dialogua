//
//  SelectAnswer.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 10/09/25.
//

import Foundation

struct SelectAnswerOption: Identifiable {
    let id: UUID = UUID()
    let text: String
}

struct SelectAnswerQuestion: Identifiable {
    let id: UUID = UUID()
    let prompt: String
    let options: [SelectAnswerOption]
    let correctOptionId: UUID
}

extension SelectAnswerQuestion {
    static var dummyQuestionsForSelectAnswer: [SelectAnswerQuestion] {
        let options1 = [
            SelectAnswerOption(text: "Saya dari Negara Jepang"),
            SelectAnswerOption(text: "Saya dari makan"),
            SelectAnswerOption(text: "Saya dari selamat pagi"),
        ]
        let q1 = SelectAnswerQuestion(
            prompt: "Petugas: Kamu dari negara mana?.\nWinner: _____",
            options: options1,
            correctOptionId: options1[0].id
        )

        return [q1]
    }
    
    static var dummyQuestionsForDialogue: [SelectAnswerQuestion] {
        let options = [
            SelectAnswerOption(text: "Petugas: Ini paspor kamu\nCynthia: Maaf"),
            SelectAnswerOption(text: "Petugas: Ini paspor kamu\nCynthia: Terima kasih")
        ]
        
        let question = SelectAnswerQuestion(
            prompt: "Select the dialogue that is correct",
            options: options,
            correctOptionId: options[1].id
        )
        
        return [question]
    }
}
