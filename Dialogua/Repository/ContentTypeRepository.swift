//
//  QuizzesRepository.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//

import Foundation
import Alamofire

class QuizzesRepository {
    func getQuizzes(_ id: Int, completion: @escaping (Result<GetLevelsResponse, AFError>) -> Void) {
        APIBuilder()
            .setPath("levels/\(id)")
            .setMethod(.get)
            .execute(GetLevelsResponse.self, completion: completion)
    }
}


//getById(_ id: Int, completion: @escaping (Result<GetLevelsResponse, AFError>) -> Void)
