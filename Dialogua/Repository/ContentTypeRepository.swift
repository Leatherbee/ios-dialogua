//
//  QuizzesRepository.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//

import Foundation
import Alamofire

class ContentTypeRepository {
    func getQuizzes(_ id: UUID, completion: @escaping (Result<[GetQuiz], AFError>) -> Void) {
        APIBuilder()
            .setPath("levels/\(id)/quizzes")
            .setMethod(.get)
            .execute([GetQuiz].self, completion: completion)
    }
    func getRoleplays(_ id: UUID, completion: @escaping (Result<[GetRoleplay], AFError>) -> Void) {
        APIBuilder()
            .setPath("levels/\(id)/roleplays")
            .setMethod(.get)
            .execute([GetRoleplay].self, completion: completion)
    }

}


//getById(_ id: Int, completion: @escaping (Result<GetLevelsResponse, AFError>) -> Void)
