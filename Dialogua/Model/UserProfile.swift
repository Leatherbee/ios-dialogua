//
//  UserProfile.swift
//  Dialogua
//
//  Created by Filza on 21/09/25.
//

import Foundation
import SwiftData

@Model
class UserProfile {
    @Attribute(.unique) var id: UUID = UUID()
    var firstName: String
    var lastName: String
    var email: String
    var currentLevel: Int
    var longestStreak: Int

    init(id: UUID = UUID(), firstName: String = "", lastName: String = "", email: String = "", currentLevel: Int = 1,  longestStreak: Int = 0) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.currentLevel = currentLevel
        self.longestStreak = longestStreak
    }
}
