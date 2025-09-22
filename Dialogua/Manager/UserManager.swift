//
//  UserConfig.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//
import SwiftUI
import Combine
class UserData: ObservableObject {
    @Published var first_name: String = ""
    @Published var last_name: String = ""
    @Published var email: String = ""
    @Published var currentLevel: Int = 1
    @Published var isFetch: Bool = false
    
    static let shared = UserData()
}
