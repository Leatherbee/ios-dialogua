//
//  AuthRespository.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import Foundation
import Alamofire

class AuthRespository {
    func Login(_ LoginRequest: LoginRequest,completion: @escaping (Result<LoginResponse, AFError>) -> Void) {
        APIBuilder()
            .setPath("api/v1/auth/login")
            .setMethod(.post)
            .setJSONEncoding()
            .addHeader(key: "Content-Type", value: "application/json")
            .addParam(key: "email", value: LoginRequest.email)
            .addParam(key: "password", value: LoginRequest.password)
            .execute(LoginResponse.self, completion: completion)
    }
    
    func Register(_ RegisterRequest: RegisterRequest, completion: @escaping (Result<RegisterResponse, AFError>) -> Void){
        APIBuilder()
            .setPath("api/v1/auth/register")
            .setMethod(.post)
            .setJSONEncoding()
            .addHeader(key: "Content-Type", value: "application/json")
            .addParam(key: "first_name", value: RegisterRequest.first_name)
            .addParam(key: "last_name", value: RegisterRequest.last_name)
            .addParam(key: "email", value: RegisterRequest.email)
            .addParam(key: "password", value: RegisterRequest.password)
            .execute(RegisterResponse.self, completion: completion)
    }
    
    func LoginWithApple(_ LoginAppleRequest: LoginAppleRequest, completion: @escaping (Result<LoginAppleResponse, AFError>) -> Void) {
        APIBuilder()
            .setPath("api/v1/auth/login/apple")
            .setMethod(.post)
            .setJSONEncoding()
            .addHeader(key: "Content-Type", value: "application/json")
            .addParam(key: "token", value: LoginAppleRequest.identiytoken)
            .execute(LoginAppleResponse.self, completion: completion)
    }
    
}
