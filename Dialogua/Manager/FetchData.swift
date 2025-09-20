//
//  FetchData.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import Foundation
import SwiftData
@MainActor
class FetchData {
    private let levelRepository = LevelsRepository()
    
    func fetchLevel(modelContext: ModelContext) async {
        let levelService = LevelService(context: modelContext)
        await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
            levelRepository.get { result in
                switch result {
                case .success(let levels):
                    Task {
                        for level in levels {
                            do{
                                try await levelService.create(level: Level(id: level.id, levelNumber: level.levelNumber, contentType: level.contentType, title: level.title, levelDescription: level.description, unit: level.unitNumber))
                            } catch{
                                print("❌ Error saving level:", error)
                            }
                
                        }
                        continuation.resume()
                    }
                    
                case .failure(let error):
                    print("❌ Error fetching levels:", error)
                    continuation.resume() 
                }
            }
        }
    }
}
