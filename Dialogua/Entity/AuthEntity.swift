//
//  AuthEntity.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import Foundation

struct LoginRequest {
    var email: String
    var password: String
}

struct LoginResponse: Decodable {
    var access_token: String?
    var user: UserEntity
}

struct LoginAppleRequest {
    var identiytoken: String
}

struct LoginAppleResponse: Decodable {
    var access_token: String?
}

struct RegisterRequest {
    var first_name: String
    var last_name: String
    var email: String
    var password: String
}

struct RegisterResponse: Decodable{
    var access_token: String?
    var user: UserEntity
}

struct RegisterAppleRequest {
    var token: String
}

struct RegisterAppleResponse {
    var access_token: String?
}

struct UserEntity: Decodable {
    var id: String
    var email: String
    var first_name: String
    var last_name: String
}

//struct GetLevelsResponse: Codable, Identifiable {
//    let id: String
//    let level: Int
//    let type: String
//    let banner: String
//    enum CodingKeys: String, CodingKey {
//        case id, level, type, banner
//    }
//}
