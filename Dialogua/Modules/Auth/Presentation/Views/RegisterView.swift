//
//  RegisterView.swift
//  Dialogua
//
//  Created by Cascade on 10/09/25.
//

import SwiftUI
import AuthenticationServices

struct RegisterView: View {
    @StateObject private var vm = RegisterViewModel()
    @State private var showAlert = false
    @EnvironmentObject private var router: NavigationRouter
    @EnvironmentObject private var AuthManager: AuthManager
    @Environment(\.modelContext) private var modelContext
    @State private var isPasswordVisible = false
    @State private var showYouAreSet = false
    
    var body: some View {
        if showYouAreSet {
            YouAreSetView()
        } else {
            VStack(spacing: 24) {
                RegisterHeaderView()
                VStack(spacing: 16) {
                    TextField("First name*", text: $vm.RegisterEntity.first_name)
                        .padding(16)
                        .font(.caption)
                        .background(Color(.white))
                        .cornerRadius(8)
                        .frame(height: 60)
                        .overlay {
                            RoundedRectangle(cornerRadius: 8)
                                .inset(by: 0.5)
                                .stroke(Color(.grey200), lineWidth: 1)
                        }
                    TextField("Last name*", text: $vm.RegisterEntity.last_name)
                        .padding(16)
                        .font(.caption)
                        .background(Color(.white))
                        .frame(height: 60)
                        .cornerRadius(8)
                        .overlay {
                            RoundedRectangle(cornerRadius: 8)
                                .inset(by: 0.5)
                                .stroke(Color(.grey200), lineWidth: 1)
                        }
                    TextField("Email address*", text: $vm.RegisterEntity.email)
                        .autocapitalization(.none)
                        .padding(16)
                        .keyboardType(.emailAddress)
                        .font(.caption)
                        .textContentType(.emailAddress)
                        .background(Color(.white))
                        .frame(height: 60)
                        .cornerRadius(8)
                        .overlay {
                            RoundedRectangle(cornerRadius: 8)
                                .inset(by: 0.5)
                                .stroke(Color(.grey200), lineWidth: 1)
                        }
                    HStack {
                        if isPasswordVisible {
                            TextField("Password (8+ character)", text: $vm.RegisterEntity.password)
                                .textContentType(.newPassword)
                                .font(.caption)
                        } else {
                            SecureField("Password (8+ character)", text: $vm.RegisterEntity.password)
                                .textContentType(.newPassword)
                                .font(.caption)
                        }
                        
                        Button(action: {
                            isPasswordVisible.toggle()
                        }) {
                            Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(16)
                    .background(Color(.white))
                    .frame(height: 60)
                    .cornerRadius(8)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .inset(by: 0.5)
                            .stroke(Color(.grey200), lineWidth: 1)
                    }
                }
                if vm.errorMessage != nil {
                    VStack {
                        Text("*Form tidak lengkap")
                            .font(.footnote)
                            .foregroundColor(Color.wrong500)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
               
                RegisterPolicyView()
                VStack(spacing: 16) {
                    Button("Continue") {
                        Task {
                            await vm.registerAtempt(authManager: AuthManager, context: modelContext)
                            if vm.errorMessage == nil {
                                UserSession.shared.justLoggedIn = true
                                await showYouAreSetAndNavigate()
                            }
                        }
                        
                    }
                    .padding(.vertical, 18)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.white))
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 0.04, green: 0.24, blue: 0.25))
                    .cornerRadius(16)
                    Text("Or")
                        .font(.body)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity, alignment: .center)
                    SignInWithAppleButton(.signUp) { request in
                        request.requestedScopes = [.email, .fullName]
                    } onCompletion: { result in
                        switch result {
                        case .success(let auth):
                            if let credential = auth.credential as? ASAuthorizationAppleIDCredential,
                               let tokenData = credential.identityToken,
                               let tokenStr = String(data: tokenData, encoding: .utf8) {
                                Task {
                                    await vm.registerWithApple(identityToken: tokenStr, authManager: AuthManager)
                                    showAlert = vm.errorMessage != nil || vm.authToken != nil
                                    if vm.errorMessage == nil {
                                        UserSession.shared.justLoggedIn = false
                                        await showYouAreSetAndNavigate()
                                    }
                                }
                            } else {
                                vm.errorMessage = "Missing Apple identity token"
                                showAlert = true
                            }
                        case .failure(let error):
                            vm.errorMessage = error.localizedDescription
                            showAlert = true
                        }
                    }
                    .signInWithAppleButtonStyle(.black)
                    .frame(maxHeight: 55)
                    .cornerRadius(16)
                }
                
                HStack(spacing: 0){
                    Text("Already Have an Account? ")
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(red: 0.69, green: 0.69, blue: 0.69))
                    Button("Sign in"){
                        vm.goToLogin(router: router)
                    } .font(.footnote)
                        .foregroundColor(.black)
                }.frame(maxWidth: .infinity)
                
            }.padding()
                .navigationTitle("Create Account")
        }
    }
    
    // MARK: - Helper Functions
    @MainActor
    private func showYouAreSetAndNavigate() async {
        showYouAreSet = true
        
        // Tunggu 3 detik
        try? await Task.sleep(nanoseconds: 3_000_000_000)
        
        // Navigate setelah 3 detik
        router.clearNavigate()
    }
}

#Preview {
    RegisterView()
}

struct RegisterHeaderView: View {
    var body: some View {
        VStack(spacing: 10) {
            Text("Welcome to Dialogua")
                .font(.body)
                .fontWeight(.bold)
                .foregroundColor(Color(.black))
                .frame(maxWidth: .infinity, alignment: .leading)
            Text("Create an account to lorem ipsum dolor sit amet ikan apa yang di air ga bisa berenang?")
                .font(.system(size: 15))
                .foregroundColor(Color(.black))
                .frame(maxWidth: .infinity, alignment: .leading)
        }

    }
}

struct RegisterPolicyView: View {
    var body: some View {
        (
            Text("By continuing you agree to Dialogue's ")
                .font(.footnote)
                .fontWeight(.semibold)
                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4)) +
            Text("User Agreement ")
                .font(.footnote)
                .fontWeight(.semibold)
                .foregroundColor(Color(red: 0.3, green: 0.57, blue: 1))
                .underline(true, pattern: .solid) +
            Text("and ")
                .font(.footnote)
                .fontWeight(.semibold)
                .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4)) +
            Text("Privacy Policy ")
                .font(.footnote)
                .fontWeight(.semibold)
                .foregroundColor(Color(red: 0.3, green: 0.57, blue: 1))
                .underline(true, pattern: .solid)
            
        ).frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - YouAreSet View
struct YouAreSetView: View {
    var body: some View {
        VStack(spacing: 32) {
            // Icon atau ilustrasi success
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 100))
                .foregroundColor(.green)
            
            VStack(spacing: 16) {
                Text("You're All Set!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                
                Text("Your account has been created successfully.")
                    .font(.body)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }
}
