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
    @Relationship(deleteRule: .cascade) var options: [Options] = []
    @Relationship(deleteRule: .cascade) var matchingPairs: [MatchingPairs] = []
    @Relationship(deleteRule: .cascade) var media: [Medias] = []
    init(id: UUID, title: String, question: String, explanation: String, objective: String, quizType: String, options: [Options] = [], media: [Medias] = [], matchingPairs: [MatchingPairs] = []) {
        self.id = id
        self.title = title
        self.question = question
        self.explanation = explanation
        self.objective = objective
        self.quizType = quizType
        self.options = options
        self.media = media
        self.matchingPairs = matchingPairs
    }
}

@Model
class Options {
    @Attribute(.unique) var id: UUID = UUID()
    var optionText: String
    var isCorrect: Bool
    var media: String?
    
    init(id: UUID, optionText: String, isCorrect: Bool, media: String? = nil) {
        self.id = id
        self.optionText = optionText
        self.isCorrect = isCorrect
        self.media = media
    }
}
