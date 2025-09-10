//
//  ContentView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import SwiftUI
import AuthenticationServices
struct ContentView: View {
    
    @State private var token: String? = nil
    @State private var error: String? = nil
    var body: some View {
        VStack {
            SignInWithAppleButton(.signIn){ request in
                request.requestedScopes = [.email, .fullName]
            }onCompletion: { result in
                switch result {
                case .success(let auth):
                    if let credential = auth.credential as? ASAuthorizationAppleIDCredential,
                       let tokenData = credential.identityToken,
                       let tokenStr = String(data: tokenData, encoding: .utf8) {
                        print("tokenStr: \(tokenStr)")
                    } else {
                        self.error = "Missing Apple identity token"
                    }
                case .failure(let error):
                    self.error = error.localizedDescription
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
