//
//  AuthViewModel.swift
//  Dialogua
//
//  Created by Cascade on 10/09/25.
//

import Foundation
import AuthenticationServices

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var email: String = ""
    @Published var password: String = ""

    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var authToken: String? = nil

    private let service: AuthServicing

    init(service: AuthServicing = AuthService.shared) {
        self.service = service
    }

    func registerWithEmail() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }
        do {
            let resp = try await service.registerWithEmail(name: name, email: email, password: password)
            if let token = resp.data.access_token {
                self.authToken = token
            } else {
                self.errorMessage = resp.message ?? "Unknown error"
            }
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }

    func registerWithApple(identityToken: String) async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }
        do {
            let resp = try await service.registerWithApple(identityToken: identityToken)
            if let token = resp.data.access_token {
                self.authToken = token
            } else {
                self.errorMessage = resp.message ?? "Unknown error"
            }
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }

    // MARK: - Login
    func loginWithEmail() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }
        do {
            let resp = try await service.loginWithEmail(email: email, password: password)
            if let token = resp.data.access_token {
                self.authToken = token
            } else {
                self.errorMessage = resp.message ?? "Unknown error"
            }
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }

    func loginWithApple(identityToken: String) async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }
        do {
            let resp = try await service.loginWithApple(identityToken: identityToken)
            
            if let token = resp.data.access_token {
                self.authToken = token
            } else {
                self.errorMessage = resp.message ?? "Unknown error"
            }
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
}
