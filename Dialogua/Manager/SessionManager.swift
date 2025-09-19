//
//  SessionManager.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 19/09/25.
//

import Foundation

final class UserSession {
    static let shared = UserSession()
    var justLoggedIn: Bool = false
    private init() {}
}
