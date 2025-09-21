//
//  RoleplayEntity.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 22/09/25.
//

import Foundation

struct GetRoleplay: Decodable, Identifiable {
    let id: UUID
    var scenario: String
    var turns: [RoleplayTurn]
    var createdAt: String
    var updatedAt: String
    enum CodingKeys: String, CodingKey {
        case id, scenario, turns, createdAt, updatedAt
    }
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(UUID.self, forKey: .id)
        self.scenario = try container.decode(String.self, forKey: .scenario)
        self.createdAt = try container.decode(String.self, forKey: .createdAt)
        self.updatedAt = try container.decode(String.self, forKey: .updatedAt)
        
        // AMAN jika API tidak mengirim "turns"
        self.turns = try container.decodeIfPresent([RoleplayTurn].self, forKey: .turns) ?? []
    }
}

struct RoleplayTurn: Decodable, Identifiable {
    let id: Int
    var turnOrder: Int
    var speaker: Speaker
    var message: String
    var videoUrl: String?
    var createdAt: String
    var updatedAt: String
}

enum Speaker: String, Decodable {
    case npc
    case user
}

struct NpcTurnsResponse: Codable {
    let roleplayId: UUID
    let npcTurns: [NpcTurn]
    let totalNpcTurns: Int
}

struct NpcTurn: Codable, Identifiable {
    let id: Int
    let turnOrder: Int
    let speaker: String
    let message: String
    let videoUrl: String
    let createdAt: String
}

struct UserTurnResponse: Codable {
    let message: String
    let turnOrder: Int
    let speaker: String
    let isMatched: Bool
    let metadata: UserTurnMetadata
}

struct UserTurnMetadata: Codable {
    let expectedVocabMatched: [String]
    let hintsUsed: Bool
    let feedback: String
}
