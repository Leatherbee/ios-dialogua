//
//  Levels.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//
import Foundation

struct GetLevelsResponse: Codable, Identifiable {
    let id: String
    var levelNumber: Int
    var contentType: ContentType
    var title: String
    var levelDescription: String
    var unit: Int
    
    enum CodingKeys: String, CodingKey {
        case id, levelNumber, contentType, title, levelDescription, unit
    }
}
