//
//  MatchingPairs.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//

import Foundation
import SwiftData

@Model
class MatchingPairs {
    @Attribute(.unique) var id: UUID = UUID()
    var leftText: String
    var rightText: String
    @Relationship(deleteRule: .cascade) var leftMedia: [Medias] = []
    @Relationship(deleteRule: .cascade) var rightMedia: [Medias] = []
    
    init(id: UUID, leftText: String, rightText: String, leftMedia: [Medias] = [], rightMedia: [Medias] = []) {
        self.id = id
        self.leftText = leftText
        self.rightText = rightText
        self.leftMedia = leftMedia
        self.rightMedia = rightMedia
    }
}

