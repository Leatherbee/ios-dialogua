//
//  Levels.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//

import Foundation
import Alamofire

class LevelsRepository {
    func get(completion: @escaping (Result<[GetLevelsResponse], AFError>) -> Void) {
            APIBuilder()
                .setPath("levels")
                .setMethod(.get)
                .execute([GetLevelsResponse].self, completion: completion)
        }
    func getById(_ id: Int, completion: @escaping (Result<GetLevelsResponse, AFError>) -> Void) {
        APIBuilder()
            .setPath("levels/\(id)")
            .setMethod(.get)
            .execute(GetLevelsResponse.self, completion: completion)
    }
    
    func getQuizzes(levelId: UUID, completion: @escaping (Result<[GetQuiz], AFError>) -> Void) {
        APIBuilder()
            .setPath("levels/\(levelId)/quizzes")
            .setMethod(.get)
            .execute([GetQuiz].self, completion: completion)
    }
}
