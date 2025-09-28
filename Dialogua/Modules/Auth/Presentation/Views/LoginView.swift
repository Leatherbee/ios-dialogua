//
//  LoginView.swift
//  Dialogua
//
//  Created by Cascade on 10/09/25.
//

import SwiftUI
import _AuthenticationServices_SwiftUI

struct LoginView: View {
    @StateObject private var vm = LoginViewModel()
    @State private var showAlert = false
    @State private var isPasswordVisible = false
    @EnvironmentObject private var router: NavigationRouter
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject private var AuthManager: AuthManager
    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 10){
                Text("Welcome Back👋")
                    .font(.title2)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .center)
                Text("Great to see you again, You’ve been missed!")
                    .font(.subheadline)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .foregroundColor(.gray)
            }
            VStack {
                TextField("Email", text: $vm.LoginEntity.email)
                    .autocapitalization(.none)
                    .padding()
                    .font(.caption)
                    .keyboardType(.emailAddress)
                    .textContentType(.emailAddress)
                    .frame(height: 60)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .inset(by: 0.5)
                            .stroke(Color(.grey200), lineWidth: 1)
                    }
                HStack {
                    if isPasswordVisible {
                        TextField("Password", text: $vm.LoginEntity.password)
                            .textContentType(.newPassword)
                            .font(.caption)
                    } else {
                        SecureField("Password", text: $vm.LoginEntity.password)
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
                .cornerRadius(8)
                .frame(height: 60)
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .inset(by: 0.5)
                        .stroke(Color(.grey200), lineWidth: 1)
                }
            }
            if vm.errorMessage != nil {
                VStack {
                    Text("*Email atau password salah")
                        .font(.footnote)
                        .foregroundColor(Color.wrong500)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            
            VStack{
                Button("Forgot Password?"){
                    
                }
                .font(.footnote)
                .fontWeight(.semibold)
                .foregroundColor(Color.gray)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            VStack(spacing: 16){
                Button{
                    Task {
                        await vm.loginAtempt(authManager: AuthManager, context: modelContext)
                        if vm.errorMessage == nil, vm.authToken != nil {
                            router.clearNavigate()
                        }
                    }
                }label: {
                    Text("Continue")
                        .font(.body)
                        .fontWeight(.semibold)
                        .foregroundColor(vm.LoginEntity.email.isEmpty || vm.LoginEntity.password.isEmpty ? .black : .white)
                        .frame(maxWidth: .infinity)
                }
                
                .padding(.vertical, 18)
                .frame(maxWidth: .infinity)
                .background(vm.LoginEntity.email.isEmpty || vm.LoginEntity.password.isEmpty ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.04, green: 0.24, blue: 0.25))
                .cornerRadius(16)
                .contentShape(Rectangle())
                .disabled(vm.isLoading || vm.LoginEntity.email.isEmpty || vm.LoginEntity.password.isEmpty)
                
                Text("Or")
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                SignInWithAppleButton(.signIn) { request in
                    request.requestedScopes = [.email, .fullName]
                } onCompletion: { result in
                    switch result {
                    case .success(let auth):
                        if let credential = auth.credential as? ASAuthorizationAppleIDCredential,
                           let tokenData = credential.identityToken,
                           let tokenStr = String(data: tokenData, encoding: .utf8) {
                            Task {
                                await vm.loginWithApple(identityToken: tokenStr, authManager: AuthManager); showAlert = vm.errorMessage != nil || vm.authToken != nil
                                if vm.errorMessage != nil {
                                    router.clearNavigate()
                                }
                            }
                        } else {
                            vm.errorMessage = "Missing Apple identity token"; showAlert = true
                        }
                    case .failure(let error):
                        vm.errorMessage = error.localizedDescription; showAlert = true
                    }
                }
                .signInWithAppleButtonStyle(.black)
                .frame(height: 55)
                .cornerRadius(16)
            }
            HStack(spacing: 2) {
                Text("Don’t have an account?")
                    .font(.system(size: 13))
                    .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                Button("Sign Up"){
                    vm.goToRegister(router: router)
                }
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(.black)
            }.frame(maxWidth: .infinity, alignment: .center)
            
            
        }.padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("Login")
    }
}

#Preview {
    LoginView()
}
