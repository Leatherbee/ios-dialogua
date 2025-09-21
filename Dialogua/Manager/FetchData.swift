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
    private let contentRepository = ContentTypeRepository()
    
    func fetchLevel(modelContext: ModelContext) async {
        let levelService = LevelService(context: modelContext)
        
        await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
            levelRepository.get { result in
                switch result {
                case .success(let levels):
                    Task {
                        for levelData in levels {
                            var quizzes: [Quizzes] = []
                            var roleplays: [Roleplay] = []
                            
                            switch levelData.contentType.lowercased() {
                            case "quiz":
                                await withCheckedContinuation { quizContinuation in
                                    self.contentRepository.getQuizzes(levelData.id) { quizResult in
                                        switch quizResult {
                                        case .success(let quizResponse):
                                            quizzes = quizResponse.map { quizData in
                                                // Map options
                                                let options = (quizData.options).map { opt in
                                                    Options(
                                                        id: UUID(),
                                                        optionText: opt.optionText,
                                                        isCorrect: opt.isCorrect,
                                                        media: opt.media?.url
                                                    )
                                                }
                                                // Map media
                                                let medias: [Medias] = (quizData.media ?? []).map { media in
                                                    Medias(
                                                        id: UUID(),
                                                        mediaType: media.mediaType.rawValue,
                                                        url: media.url
                                                    )
                                                }
                                                // Map matching pairs including optional media on each side
                                                let pairs: [MatchingPairs] = (quizData.matchingPairs).map { pair in
                                                    var left: [Medias] = []
                                                    var right: [Medias] = []
                                                    if let l = pair.leftMedia {
                                                        left = [Medias(id: UUID(), mediaType: l.mediaType.rawValue, url: l.url)]
                                                    }
                                                    if let r = pair.rightMedia {
                                                        right = [Medias(id: UUID(), mediaType: r.mediaType.rawValue, url: r.url)]
                                                    }
                                                    return MatchingPairs(
                                                        id: UUID(),
                                                        leftText: pair.leftText,
                                                        rightText: pair.rightText,
                                                        leftMedia: left,
                                                        rightMedia: right
                                                    )
                                                }
                                                return Quizzes(
                                                    id: quizData.id,
                                                    title: quizData.title,
                                                    question: quizData.question,
                                                    explanation: quizData.explanation ?? "",
                                                    objective: quizData.objective,
                                                    quizType: quizData.quizType.rawValue,
                                                    options: options,
                                                    media: medias,
                                                    matchingPairs: pairs
                                                )
                                            }
                                        case .failure(let error):
                                            print("❌ Error fetching quizzes for level \(levelData.id):", error)
                                        }
                                        quizContinuation.resume()
                                    }
                                }
                            case "roleplay":
                                await withCheckedContinuation { roleplayContinuation in
                                    self.contentRepository.getRoleplays(levelData.id) { roleplayResult in
                                        switch roleplayResult {
                                        case .success(let roleplayResponse):
                                            roleplays = roleplayResponse.map { rpData in
                                                let turns = rpData.turns
                                                    .sorted(by: { $0.turnOrder < $1.turnOrder })
                                                    .map { turnData in
                                                        Turn(
                                                            id: turnData.id,
                                                            turnOrder: turnData.turnOrder,
                                                            speaker: turnData.speaker.rawValue,
                                                            message: turnData.message,
                                                            videoUrl: turnData.videoUrl
                                                        )
                                                    }
                                                let rp = Roleplay(id: rpData.id, scenario: rpData.scenario, turns: turns)
                                                return rp
                                            }
                                        case .failure(let error):
                                            print("❌ Error fetching roleplays for level \(levelData.id):", error)
                                        }
                                        roleplayContinuation.resume()
                                    }
                                }
                            default:
                                break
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
                            
                            // MARK: - Simpan ke SwiftData
                            do {
                                try await levelService.create(level: level)
                                print("✅ Level \(level.id) saved. Quizzes: \(quizzes.count), Roleplays: \(roleplays.count)")
                            } catch {
                                print("❌ Error saving level \(level.id):", error)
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
