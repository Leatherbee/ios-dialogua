//
//  Roleplay.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//
import SwiftData
import Foundation

@Model
class Roleplay {
    @Attribute(.unique) var id: UUID = UUID()
    var scenario: String
    @Relationship(deleteRule: .cascade) var turns: [Turn] = []
    @Relationship(deleteRule: .cascade) var media: [Medias] = []
    init(id: UUID, scenario: String, turns: [Turn] = [], media: [Medias] = []) {
        self.id = id
        self.scenario = scenario
        self.turns = turns
        self.media = media
    }
}

@Model
class Turn {
    @Attribute(.unique) var id: Int
    var turnOrder: Int
    var speaker: String
    var message: String
    var videoUrl: String?
    init(id: Int, turnOrder: Int, speaker: String, message: String, videoUrl: String? = nil) {
        self.id = id
        self.turnOrder = turnOrder
        self.speaker = speaker
        self.message = message
        self.videoUrl = videoUrl
    }
}
