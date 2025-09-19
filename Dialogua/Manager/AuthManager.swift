//
//  AuthManager.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import Combine

class AuthManager: ObservableObject {
    @Published var isLoggedIn: Bool = false
    private let tokenConfig = TokenConfig.shared

    init() {
        isLoggedIn = tokenConfig.getToken() != nil
    }

    func login(with token: String) {
        tokenConfig.saveToken(token)
        isLoggedIn = true
    }

    func logout() {
        tokenConfig.deleteToken()
        isLoggedIn = false
    }
}
