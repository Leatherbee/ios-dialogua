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
    var contentType: String
    var title: String
    var description: String
    var unitNumber: Int
    var unitName: String?
    var quizzes: [GetQuiz]
    var roleplays: [GetRoleplay]
    
    enum CodingKeys: String, CodingKey {
        case id, levelNumber, contentType, title, description, unitNumber, unitName, quizzes, roleplays
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(UUID.self, forKey: .id)
        self.levelNumber = try container.decode(Int.self, forKey: .levelNumber)
        self.contentType = try container.decode(String.self, forKey: .contentType)
        self.title = try container.decode(String.self, forKey: .title)
        self.description = try container.decode(String.self, forKey: .description)
        self.unitNumber = try container.decode(Int.self, forKey: .unitNumber)
        self.unitName = try container.decodeIfPresent(String.self, forKey: .unitName)
        self.quizzes = try container.decodeIfPresent([GetQuiz].self, forKey: .quizzes) ?? []
        self.roleplays = try container.decodeIfPresent([GetRoleplay].self, forKey: .roleplays) ?? []
    }
}

enum GetContentType: String, Decodable {
    case quiz
    case roleplay
}

struct GetQuiz: Decodable, Identifiable {
    let id: UUID
    var title: String
    var question: String
    var explanation: String?
    var objective: String
    var quizType: QuizType
    var options: [Option]
    var matchingPairs: [MatchingPair]
    var media: [Media]?
    
    enum CodingKeys: String, CodingKey {
        case id, title, question, explanation, objective, quizType, options, matchingPairs, media
    }
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(UUID.self, forKey: .id)
        self.title = try container.decode(String.self, forKey: .title)
        self.question = try container.decode(String.self, forKey: .question)
        self.explanation = try container.decodeIfPresent(String.self, forKey: .explanation)
        self.objective = try container.decode(String.self, forKey: .objective)
        self.quizType = try container.decode(QuizType.self, forKey: .quizType)
        
        self.options = try container.decodeIfPresent([Option].self, forKey: .options) ?? []
        self.matchingPairs = try container.decodeIfPresent([MatchingPair].self, forKey: .matchingPairs) ?? []
        self.media = try container.decodeIfPresent([Media].self, forKey: .media) ?? []
    }
}

enum QuizType: String, Decodable {
    case multipleChoice = "multiple_choice"
    case matchingItem = "matching_item"
}

struct Option: Decodable, Identifiable {
    let id: String
    var optionText: String
    var isCorrect: Bool
    var createdAt: String
    var updatedAt: String
    var media: Media?
}

struct MatchingPair: Decodable, Identifiable {
    let id: String
    var leftText: String
    var rightText: String
    var leftMedia: Media?
    var rightMedia: Media?
    var metadata: String?
    var createdAt: String
    var updatedAt: String
}

struct Media: Decodable, Identifiable {
    let id: String
    var mediaType: MediaType
    var url: String
    var metadata: String?
    var createdAt: String
    var updatedAt: String
}

enum MediaType: String, Decodable {
    case image
    case video
}

//struct GetRoleplay: Decodable, Identifiable {
//    let id: UUID
//    var scenario: String
//    var turns: [RoleplayTurn]
//    var createdAt: String
//    var updatedAt: String
//    enum CodingKeys: String, CodingKey {
//        case id, scenario, turns, createdAt, updatedAt
//    }
//    init(from decoder: Decoder) throws {
//        let container = try decoder.container(keyedBy: CodingKeys.self)
//        self.id = try container.decode(UUID.self, forKey: .id)
//        self.scenario = try container.decode(String.self, forKey: .scenario)
//        self.createdAt = try container.decode(String.self, forKey: .createdAt)
//        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
//        
//        // AMAN jika API tidak mengirim "turns"
//        self.turns = try container.decodeIfPresent([RoleplayTurn].self, forKey: .turns) ?? []
//    }
//}
//
//struct RoleplayTurn: Decodable, Identifiable {
//    let id: Int
//    var turnOrder: Int
//    var speaker: Speaker
//    var message: String
//    var videoUrl: String?
//    var createdAt: String
//    var updatedAt: String
//}
//
//enum Speaker: String, Decodable {
//    case npc
//    case user
//}

