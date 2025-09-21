//
//  Levels.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import SwiftData
import Foundation

enum ContentType: String, Codable, Hashable {
    case roleplay = "roleplay"
    case quiz = "quiz"
}

@Model
class Level {
    @Attribute(.unique) var id: UUID = UUID()
    var levelNumber: Int
    var contentType: ContentType
    var title: String
    var levelDescription: String
    var unit: Int
    @Relationship(deleteRule: .cascade) var quizzes: [Quizzes] = []
    @Relationship(deleteRule: .cascade) var roleplays: [Roleplay] = []
    
    init(id: UUID,
        levelNumber: Int,
         contentType: ContentType,
         title: String,
         levelDescription: String,
         unit: Int,
         quizzes: [Quizzes] = [],
         roleplays: [Roleplay] = []) {
        self.id = id
        self.levelNumber = levelNumber
        self.contentType = contentType
        self.title = title
        self.levelDescription = levelDescription
        self.unit = unit
        self.quizzes = quizzes
        self.roleplays = roleplays
    }
}
