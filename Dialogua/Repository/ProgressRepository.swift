//
//  ProgressRepository.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//

import Foundation
import Alamofire

class ProgressRepository{
    func getProgressByID(_ id: UUID, completion: @escaping (Result<GetProgressResponse, AFError>) -> Void) {
        APIBuilder()
            .setPath("progress/users/\(id)/levels")
            .setMethod(.get)
            .execute(GetProgressResponse.self, completion: completion)
    }
}
