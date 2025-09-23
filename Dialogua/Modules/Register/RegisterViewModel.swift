//
//  RegisterViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import Foundation
import SwiftData

@MainActor
class RegisterViewModel: ObservableObject {
    @Published var RegisterEntity: RegisterRequest = RegisterRequest(first_name: "", last_name: "", email: "", password: "")
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var authToken: String? = nil
    
    private let repository = AuthRespository()
    
    func registerAtempt(authManager: AuthManager, context: ModelContext) async {
        errorMessage = nil
        isLoading = true
        let userService = UserProfileService(modelContext: context)
        
        let result: RegisterResponse? = await withCheckedContinuation { (continuation: CheckedContinuation<RegisterResponse?, Never>) in
            repository.Register(RegisterEntity) { [weak self] result in
                guard let self = self else {
                    continuation.resume(returning: nil)
                    return
                }
                
                self.isLoading = false
                
                switch result {
                case .success(let response):
                    self.authToken = response.access_token
                    authManager.login(with: authToken!)
                    print("✅ Register sukses, token: \(response.access_token ?? "No token")")
                    continuation.resume(returning: response)
                    
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    print("❌ Register gagal: \(error)")
                    continuation.resume(returning: nil)
                }
            }
        }
        if let response = result {
            do {
                _ = try await userService.createOrUpdateProfile(
                    firstName: response.user.first_name,
                    lastName: response.user.last_name,
                    email: response.user.email,
                    currentLevel: 0
                )
            } catch {
                self.errorMessage = error.localizedDescription
                print("❌ Failed to persist user profile: \(error)")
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

