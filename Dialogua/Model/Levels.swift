//
//  Levels.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import SwiftData
import Foundation

enum ContentType: String, Codable, Hashable {
    case roleplay = "Roleplay"
    case quiz = "Quiz"
}

@Model
class Level {
    @Attribute(.unique) var id: UUID = UUID()
    var levelNumber: Int
    var contentType: ContentType
    var title: String
    var levelDescription: String
    var unit: Int
    var program: Programs
    
    init(id: UUID ,levelNumber: Int, contentType: ContentType, title: String, levelDescription: String, unit: Int, program: Programs) {
        self.id = id
        self.levelNumber = levelNumber
        self.contentType = contentType
        self.title = title
        self.levelDescription = levelDescription
        self.unit = unit
        self.program = program
    }
}

