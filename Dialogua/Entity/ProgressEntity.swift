//
//  ProgressEntity.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//

import Foundation

struct GetProgressResponse: Decodable {
    var userId: UUID
    var summary: Summary
}

struct Summary: Decodable {
    var completedLevels: Int
}
