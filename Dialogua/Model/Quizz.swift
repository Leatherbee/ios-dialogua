//
//  Quizz.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//
import SwiftData
import Foundation

@Model
class Quizzes {
    @Attribute(.unique) var id: UUID = UUID()
    var title: String
    var question: String
    var explanation: String
    var objective: String
    var quizType: String
    
    init(id: UUID, title: String, question: String, explanation: String, objective: String, quizType: String) {
        self.id = id
        self.title = title
        self.question = question
        self.explanation = explanation
        self.objective = objective
        self.quizType = quizType
    }
}
