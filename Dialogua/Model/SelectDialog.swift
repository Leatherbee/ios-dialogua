//
//  SelectDialog.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 10/09/25.
//

import Foundation

struct Dialogue: Identifiable, Equatable {
    let id: UUID = UUID()
    let personOne: String
    let personTwo: String
    let convoOne: String
    let convoTwo: String
}

struct DialogueOption: Identifiable {
    let id: UUID = UUID()
    let options: [Dialogue]
}

struct SelectDialogueQuestion: Identifiable {
    let id: UUID = UUID()
    let prompt: String
    let options: [DialogueOption]
    let correctOptionId: UUID
}

// Dummy
extension SelectDialogueQuestion {
    static var dummyQuestions: [SelectDialogueQuestion] {
        let options1 = [
            DialogueOption(
                options: [
                    Dialogue(
                        personOne: "Petugas",
                        personTwo: "Cynthia",
                        convoOne: "Ini paspor kamu",
                        convoTwo: "Terima kasih, Pak."
                    ),
                    Dialogue(
                        personOne: "Petugas",
                        personTwo: "Cynthia",
                        convoOne: "Ini bukti pembayaran",
                        convoTwo: "Maaf"
                    )
                ]
            )
        ]
        
        let q1 = SelectDialogueQuestion(
            prompt: "Select the dialogue that is correct",
            options: options1,
            correctOptionId: options1[0].id
        )
        return [q1]
    }
}
