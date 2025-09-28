//
//  HTTPMethodType.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Alamofire

enum HTTPMethodType {
    case get, post, put, delete
    
    var afMethod: HTTPMethod {
        switch self {
        case .get: return .get
        case .post: return .post
        case .put: return .put
        case .delete: return .delete
        }
    }
}
