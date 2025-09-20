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
    
    enum CodingKeys: String, CodingKey {
        case id
        case levelNumber
        case contentType
        case title
        case description
        case unitNumber
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(UUID.self, forKey: .id)
        self.levelNumber = try container.decode(Int.self, forKey: .levelNumber)
        self.contentType = try container.decode(ContentType.self, forKey: .contentType)
        self.title = try container.decode(String.self, forKey: .title)
        self.description = try container.decode(String.self, forKey: .description) 
        self.unitNumber = try container.decode(Int.self, forKey: .unitNumber)
    }
}

