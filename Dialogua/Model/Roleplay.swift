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
    
    init(id: UUID, scenario: String) {
        self.id = id
        self.scenario = scenario
    }
}
