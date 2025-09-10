//
//  RegisterView.swift
//  Dialogua
//
//  Created by Cascade on 10/09/25.
//

import SwiftUI
import AuthenticationServices

struct RegisterView: View {
    @StateObject private var vm = AuthViewModel()
    @State private var showAlert = false

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Create an account")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    TextField("Name", text: $vm.name)
                        .textContentType(.name)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)

                    TextField("Email", text: $vm.email)
                        .keyboardType(.emailAddress)
                        .textContentType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)

                    SecureField("Password", text: $vm.password)
                        .textContentType(.newPassword)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)

                    Button(action: {
                        Task { await vm.registerWithEmail(); showAlert = vm.errorMessage != nil || vm.authToken != nil }
                    }) {
                        HStack {
                            if vm.isLoading { ProgressView() }
                            Text("Register with Email")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .disabled(vm.isLoading || vm.email.isEmpty || vm.password.count < 6 || vm.name.isEmpty)
                }

                HStack { Rectangle().frame(height: 1).foregroundColor(.secondary); Text("or").foregroundColor(.secondary); Rectangle().frame(height: 1).foregroundColor(.secondary) }

                SignInWithAppleButton(.signUp) { request in
                    request.requestedScopes = [.email, .fullName]
                } onCompletion: { result in
                    switch result {
                    case .success(let auth):
                        if let credential = auth.credential as? ASAuthorizationAppleIDCredential,
                           let tokenData = credential.identityToken,
                           let tokenStr = String(data: tokenData, encoding: .utf8) {
                            Task { await vm.registerWithApple(identityToken: tokenStr); showAlert = vm.errorMessage != nil || vm.authToken != nil }
                        } else {
                            vm.errorMessage = "Missing Apple identity token"; showAlert = true
                        }
                    case .failure(let error):
                        vm.errorMessage = error.localizedDescription; showAlert = true
                    }
                }
                .signInWithAppleButtonStyle(.black)
                .frame(height: 50)
                .cornerRadius(12)

                Spacer()
            }
            .padding()
            .navigationTitle("Register")
            .alert(isPresented: $showAlert) {
                if let token = vm.authToken {
                    return Alert(title: Text("Success"), message: Text("Token: \(token)"), dismissButton: .default(Text("OK")))
                } else {
                    return Alert(title: Text("Error"), message: Text(vm.errorMessage ?? "Unknown error"), dismissButton: .default(Text("OK")))
                }
            }
        }
    }
}

#Preview {
    RegisterView()
}
