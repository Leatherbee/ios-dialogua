//
//  LoginViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import Foundation

@MainActor
class LoginViewModel: ObservableObject {
    @Published var LoginEntity: LoginRequest = LoginRequest(email: "", password: "")
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var authToken: String? = nil
    
    private let repository = AuthRespository()
    
    func loginAtempt() async {
        errorMessage = nil
        isLoading = true
        await withCheckedContinuation { continuation in
            repository.Login(LoginEntity) { [weak self] result in
                guard let self = self else {
                    continuation.resume()
                    return
                }
                
                self.isLoading = false
                
                switch result {
                case .success(let response):
                    self.authToken = response.access_token
                    print("✅ Register sukses, token: \(response.access_token ?? "No token")")
                    
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    print("❌ Register gagal: \(error)")
                }
                
                continuation.resume() // biar fungsi async selesai
            }
        }
    }
}

