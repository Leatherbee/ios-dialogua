//
//  UserActivity.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//

import SwiftData
import Foundation

@Model
class UserActivity {
    @Attribute(.unique) var id: UUID = UUID()
    var date: Date
    
    init(date: Date = Date()) {
        self.date = date
    }
}

