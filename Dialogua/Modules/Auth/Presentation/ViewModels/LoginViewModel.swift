//
//  LoginViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import Foundation
import SwiftData

@MainActor
class LoginViewModel: ObservableObject {
    @Published var LoginEntity: LoginRequest = LoginRequest(email: "", password: "")
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var authToken: String? = nil
    
    private let repository = AuthRespository()
    private let progressRepository = ProgressRepository()
    
    func loginAtempt(authManager: AuthManager, context: ModelContext) async {
        errorMessage = nil
        let userService = UserProfileService(modelContext: context)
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
                    authManager.login(with: self.authToken!)
                    
                    self.progressRepository.getProgressByID(response.user.id) { progressResult in
                        switch progressResult {
                        case .success(let progressResponse):
                            let completedLevels = progressResponse.summary.completedLevels
                            
                            Task {
                                do {
                                    _ = try await userService.createOrUpdateProfile(
                                        id: response.user.id,
                                        firstName: response.user.first_name,
                                        lastName: response.user.last_name,
                                        email: response.user.email,
                                        currentLevel: completedLevels
                                    )
                                    print("✅ Create user is success")
                                } catch {
                                    print("❌ Error saving user:", error)
                                }
                                
                                continuation.resume()
                            }
                            
                        case .failure(let error):
                            print("❌ Gagal ambil progress:", error)
                            continuation.resume()
                        }
                    }
                    
                    print("✅ Register sukses, token: \(response.access_token ?? "No token")")
                    
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    print("❌ Register gagal: \(error)")
                    continuation.resume()
                }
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

