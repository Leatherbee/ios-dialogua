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
                        for levelData in levels {
                            let quizzes = (levelData.quizzes ?? []).map { quizData in
                                Quizzes(
                                    id: quizData.id,
                                    title: quizData.title,
                                    question: quizData.question,
                                    explanation: quizData.explanation ?? "",
                                    objective: quizData.objective,
                                    quizType: quizData.quizType
                                )
                            }
                             
                            let roleplays = (levelData.roleplays ?? []).map { roleplayData in
                                Roleplay( id: roleplayData.id,scenario: roleplayData.scenario)
                            }
                            
                            let level = Level(
                                id: levelData.id,
                                levelNumber: levelData.levelNumber,
                                contentType: levelData.contentType,
                                title: levelData.title,
                                levelDescription: levelData.description,
                                unit: levelData.unitNumber,
                                quizzes: quizzes,
                                roleplays: roleplays
                            )
                            
                            do {
                                try await levelService.create(level: level)
                            } catch {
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

