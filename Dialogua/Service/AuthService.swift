//
//  AuthService.swift
//  Dialogua
//
//  Created by Cascade on 10/09/25.
//

import Foundation
import Alamofire

struct RegisterEmailRequest: Encodable {
    let name: String
    let email: String
    let password: String
}

struct RegisterAppleRequest: Encodable {
    // Identity token (JWT) from Sign in with Apple
    let token: String
}

struct LoginEmailRequest: Encodable {
    let email: String
    let password: String
}

struct LoginAppleRequest: Encodable {
    let token: String
}

struct AuthResponse: Decodable {
    let data: AuthData
    let message: String?
}
struct AuthData: Decodable {
    let access_token: String?
}

protocol AuthServicing {
    func registerWithEmail(name: String, email: String, password: String) async throws -> AuthResponse
    func registerWithApple(identityToken: String) async throws -> AuthResponse
    
    // Login
    func loginWithEmail(email: String, password: String) async throws -> AuthResponse
    func loginWithApple(identityToken: String) async throws -> AuthResponse
}

final class AuthService: AuthServicing {
    static let shared = AuthService()
    private init() {}

    private let baseURL = "https://4d9b342cb69a.ngrok-free.app"

    func registerWithEmail(name: String, email: String, password: String) async throws -> AuthResponse {
        let url = baseURL + "/auth/register"
        let req = RegisterEmailRequest(name: name, email: email, password: password)
        let dataTask = AF.request(url,
                                  method: .post,
                                  parameters: req,
                                  encoder: JSONParameterEncoder.default,
                                  headers: HTTPHeaders(["Content-Type": "application/json"]))
            .serializingDecodable(AuthResponse.self)
        return try await dataTask.value
    }

    func registerWithApple(identityToken: String) async throws -> AuthResponse {
        let url = baseURL + "/auth/register/apple"
        let req = RegisterAppleRequest(token: identityToken)
        let dataTask = AF.request(url,
                                  method: .post,
                                  parameters: req,
                                  encoder: JSONParameterEncoder.default,
                                  headers: HTTPHeaders(["Content-Type": "application/json"]))
            .serializingDecodable(AuthResponse.self)
        return try await dataTask.value
    }

    // MARK: - Login
    func loginWithEmail(email: String, password: String) async throws -> AuthResponse {
        let url = baseURL + "/auth/login"
        let req = LoginEmailRequest(email: email, password: password)
        let dataTask = AF.request(url,
                                  method: .post,
                                  parameters: req,
                                  encoder: JSONParameterEncoder.default,
                                  headers: HTTPHeaders(["Content-Type": "application/json"]))
            .serializingDecodable(AuthResponse.self)
        return try await dataTask.value
    }

    func loginWithApple(identityToken: String) async throws -> AuthResponse {
        let url = baseURL + "/auth/login/apple"
        let req = LoginAppleRequest(token: identityToken)
        let dataTask = AF.request(url,
                                  method: .post,
                                  parameters: req,
                                  encoder: JSONParameterEncoder.default,
                                  headers: HTTPHeaders(["Content-Type": "application/json"]))
            .serializingDecodable(AuthResponse.self)
        return try await dataTask.value
    }
}
