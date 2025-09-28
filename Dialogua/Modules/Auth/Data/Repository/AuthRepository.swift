//
//  AuthRepository.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Foundation

protocol AuthRepository {
    func login(_ request: LoginRequestDTO, completion: @escaping (Result<UserEntity, Error>) -> Void)
    func register(_ request: RegisterRequestDTO, completion: @escaping (Result<UserEntity, Error>) -> Void)
    func loginWithApple(_ request: LoginAppleRequestDTO, completion: @escaping (Result<LoginAppleResponseDTO, Error>) -> Void)
}
