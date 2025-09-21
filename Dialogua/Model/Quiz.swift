//
//  Quizzes.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import SwiftData
import Foundation

enum QuizzesType: Codable, Hashable {
    case matchingItem
    case multipleChoice
}
@Model
class Quizz {
    @Attribute(.unique) var id: UUID = UUID()
    var title: String
    var quiestion: String
    var objective: String
    var quizType: QuizzesType
    init(id: UUID, title: String, quiestion: String, objective: String, quizType: QuizzesType) {
        self.id = id
        self.title = title
        self.quiestion = quiestion
        self.objective = objective
        self.quizType = quizType
    }
}


