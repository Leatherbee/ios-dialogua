//
//  AuthRemoteDataSource.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Alamofire
import Foundation

final class AuthRemoteDataSource {
    private let apiClient: APIClient
    
    init(apiClient: APIClient = APIClient()) {
        self.apiClient = apiClient
    }
    
    // MARK: - Login
    func login(_ request: LoginRequestDTO, completion: @escaping (Result<LoginResponseDTO, AFError>) -> Void) {
        let builder = APIRequestBuilder()
            .setPath("auth/login")
            .setMethod(.post)
            .setJSONEncoding()
            .addHeader(key: "Content-Type", value: "application/json")
            .addParam(key: "email", value: request.email)
            .addParam(key: "password", value: request.password)
        
        apiClient.execute(request: builder.build(), responseType: LoginResponseDTO.self, completion: completion)
    }
    
    // MARK: - Register
    func register(_ request: RegisterRequestDTO, completion: @escaping (Result<RegisterResponseDTO, AFError>) -> Void) {
        let builder = APIRequestBuilder()
            .setPath("auth/register")
            .setMethod(.post)
            .setJSONEncoding()
            .addHeader(key: "Content-Type", value: "application/json")
            .addParam(key: "first_name", value: request.firstName)
            .addParam(key: "last_name", value: request.lastName)
            .addParam(key: "email", value: request.email)
            .addParam(key: "password", value: request.password)
        
        apiClient.execute(request: builder.build(), responseType: RegisterResponseDTO.self, completion: completion)
    }
    
    // MARK: - Login with Apple
    func loginWithApple(_ request: LoginAppleRequestDTO, completion: @escaping (Result<LoginAppleResponseDTO, AFError>) -> Void) {
        let builder = APIRequestBuilder()
            .setPath("auth/login/apple")
            .setMethod(.post)
            .setJSONEncoding()
            .addHeader(key: "Content-Type", value: "application/json")
            .addParam(key: "token", value: request.identityToken)
        
        apiClient.execute(request: builder.build(), responseType: LoginAppleResponseDTO.self, completion: completion)
    }
    
    // MARK: - Register with Apple
    func registerWithApple(_ request: RegisterAppleRequestDTO, completion: @escaping (Result<RegisterAppleResponseDTO, AFError>) -> Void) {
        let builder = APIRequestBuilder()
            .setPath("auth/register/apple")
            .setMethod(.post)
            .setJSONEncoding()
            .addHeader(key: "Content-Type", value: "application/json")
            .addParam(key: "first_name", value: request.token)
            .addParam(key: "last_name", value: request.token)
    }
}
