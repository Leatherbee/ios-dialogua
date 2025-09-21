//
//  Levels.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//
import Foundation

struct GetLevelsResponse: Decodable, Identifiable {
    let id: UUID
    var levelNumber: Int
    var contentType: ContentType
    var title: String
    var description: String
    var unitNumber: Int
    var quizzes: [GetQuizzes]?
    var roleplays: [GetRoleplay]?
    
    enum CodingKeys: String, CodingKey {
        case id
        case levelNumber
        case contentType
        case title
        case description
        case unitNumber
        case quizzes
        case roleplays
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(UUID.self, forKey: .id)
        self.levelNumber = try container.decode(Int.self, forKey: .levelNumber)
        self.contentType = try container.decode(ContentType.self, forKey: .contentType)
        self.title = try container.decode(String.self, forKey: .title)
        self.description = try container.decode(String.self, forKey: .description) 
        self.unitNumber = try container.decode(Int.self, forKey: .unitNumber)
        self.quizzes = try? container.decode([GetQuizzes].self, forKey: .quizzes)
        self.roleplays = try? container.decode([GetRoleplay].self, forKey: .roleplays)
    }
}



struct GetQuizzes: Decodable {
    let id: UUID
    var title: String
    var question: String
    var explanation: String?
    var quizType: String
    var objective: String
}

struct GetRoleplay: Decodable {
    let id: UUID
    var scenario: String
}
