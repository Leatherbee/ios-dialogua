//
//  Levels.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//
import Foundation

struct GetLevelsResponse: Codable, Identifiable {
    let id: String
    let level: Int
    let type: String
    let banner: String
    enum CodingKeys: String, CodingKey {
        case id, level, type, banner
    }
}
