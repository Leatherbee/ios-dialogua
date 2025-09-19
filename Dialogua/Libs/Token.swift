//
//  TokenConfig.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import SwiftKeychainWrapper
class TokenConfig {
    static let shared = TokenConfig()
    private let tokenKey = "accessToken"
    
    func saveToken(_ token: String) {
        KeychainWrapper.standard.set(token, forKey: tokenKey)
    }
    
    func getToken() -> String? {
        KeychainWrapper.standard.string(forKey: tokenKey)
    }
    
    func deleteToken() {
        KeychainWrapper.standard.remove(forKey: KeychainWrapper.Key(rawValue: tokenKey))
    }
}
