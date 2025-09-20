//
//  LevelService.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import Foundation
import SwiftData

protocol LevelServiceProtocol {
    func getLevels() async throws -> [Level]
}

class LevelService: LevelServiceProtocol {
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func getLevels() async throws -> [Level]{
        let descriptor = FetchDescriptor<Level>(
            sortBy: [.init(\.levelNumber, order: .forward)]
        )
        return try context.fetch(descriptor)
    }
    
    func create(level: Level) async throws {
        context.insert(level)
        try context.save()
    }
    
    func delete(_ level: Level) async throws {
        context.delete(level)
        try context.save()
    }
}
