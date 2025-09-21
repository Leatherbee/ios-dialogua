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
    
    func loginAtempt(authManager: AuthManager) async {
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
                    authManager.login(with: authToken!)
                    UserData.shared.email = response.user.email
                    UserData.shared.first_name = response.user.first_name
                    UserData.shared.last_name = response.user.last_name
                    print("✅ Register sukses, token: \(response.access_token ?? "No token")")
                    
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    print("❌ Register gagal: \(error)")
                }
                
                continuation.resume()
            }
        }
    }
    
    func loginWithApple(identityToken: String, authManager: AuthManager) async {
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
                    print("✅ Login sukses, token: \(response.access_token ?? "No token")")
                    
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    print("❌ Login gagal: \(error)")
                }
                
                continuation.resume()
            }
        }
    }
    func goToRegister(router: NavigationRouter){
        router.navigate(to: .register)
    }


}

