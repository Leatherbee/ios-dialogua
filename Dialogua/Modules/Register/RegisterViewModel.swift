//
//  RegisterViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import Foundation

@MainActor
class RegisterViewModel: ObservableObject {
    @Published var RegisterEntity: RegisterRequest = RegisterRequest(first_name: "", last_name: "", email: "", password: "")
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var authToken: String? = nil
    
    private let repository = AuthRespository()
    
    func registerAtempt(authManager: AuthManager) async {
        errorMessage = nil
        isLoading = true
        
        await withCheckedContinuation { continuation in
            repository.Register(RegisterEntity) { [weak self]result in
                guard let self = self else {
                    continuation.resume()
                    return
                }
                
                self.isLoading = false
                
                switch result {
                case .success(let response):
                    self.authToken = response.access_token
                    authManager.login(with: authToken!)
                    print("✅ Register sukses, token: \(response.access_token ?? "No token")")
                    
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    print("❌ Register gagal: \(error)")
                }
                
                continuation.resume()
            }
        }
    }
    func registerWithApple(identityToken: String, authManager: AuthManager) async {
        errorMessage = nil
        isLoading = true
        await withCheckedContinuation { continuation in
            repository.LoginWithApple(LoginAppleRequest(identiytoken: identityToken)) { [weak self] result in
                guard let self = self else {
                    continuation.resume()
                    return
                }
                
                self.isLoading = false
                
                switch result {
                case .success(let response):
                    self.authToken = response.access_token
                    authManager.login(with: authToken!)
                    print("✅ Register sukses, token: \(response.access_token ?? "No token")")
                    
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    print("❌ Register gagal: \(error)")
                }
                
                continuation.resume()
            }
        }
    }
    
    func goToLogin(router: NavigationRouter){
        router.navigate(to: .login)
    }
    
}
