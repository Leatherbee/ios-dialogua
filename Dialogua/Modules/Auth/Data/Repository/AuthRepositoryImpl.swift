//
//  AuthRepositoryImpl.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Foundation
import Alamofire

final class AuthRepositoryImpl: AuthRepository {
    
    private let remoteDataSource: AuthRemoteDataSource
    
    init(remoteDataSource: AuthRemoteDataSource = AuthRemoteDataSource()) {
        self.remoteDataSource = remoteDataSource
    }
    
    func login(_ request: LoginRequestDTO, completion: @escaping (Result<UserEntity, Error>) -> Void) {
        remoteDataSource.login(request) { result in
            switch result {
            case .success(let response):
                let userEntity = response.user.toEntity()
                completion(.success(userEntity))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func register(_ request: RegisterRequestDTO, completion: @escaping (Result<UserEntity, Error>) -> Void) {
        remoteDataSource.register(request) { result in
            switch result {
            case .success(let response):
                let userEntity = response.user.toEntity()
                completion(.success(userEntity))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
    
    func loginWithApple(_ request: LoginAppleRequestDTO, completion: @escaping (Result<LoginAppleResponseDTO, Error>) -> Void) {
        remoteDataSource.loginWithApple(request) { result in
            switch result {
            case .success(let response):
                let tokenEntity = LoginAppleResponseDTO(accessToken: response.accessToken ?? "")
                completion(.success(tokenEntity))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}

