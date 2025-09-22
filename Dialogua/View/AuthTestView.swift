//import SwiftUI
//import Foundation
//
//struct AuthTestView: View {
//    @StateObject private var authManager = AuthManager()
//    @State private var testResults: [String] = []
//    @State private var isRunningTests = false
//    @State private var accessToken = ""
//    @State private var refreshToken = ""
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 20) {
//                Text("Authentication Test Suite")
//                    .font(.title2)
//                    .fontWeight(.bold)
//                
//                // Token Input Section
//                VStack(alignment: .leading, spacing: 10) {
//                    Text("Test Tokens")
//                        .font(.headline)
//                    
//                    VStack(spacing: 8) {
//                        TextField("Access Token", text: $accessToken)
//                            .textFieldStyle(RoundedBorderTextFieldStyle())
//                            .font(.caption)
//                        
//                        TextField("Refresh Token", text: $refreshToken)
//                            .textFieldStyle(RoundedBorderTextFieldStyle())
//                            .font(.caption)
//                    }
//                }
//                .padding()
//                .background(Color.gray.opacity(0.1))
//                .cornerRadius(10)
//                
//                // Authentication Status
//                VStack(alignment: .leading, spacing: 8) {
//                    Text("Authentication Status")
//                        .font(.headline)
//                    
//                    HStack {
//                        Text("Logged In:")
//                        Text(authManager.isLoggedIn ? "✅ Yes" : "❌ No")
//                            .foregroundColor(authManager.isLoggedIn ? .green : .red)
//                    }
//                    
//                    if authManager.isLoggedIn {
//                        Text("Access Token: \(getStoredAccessToken())")
//                            .font(.caption)
//                            .foregroundColor(.secondary)
//                        
//                        Text("Refresh Token: \(getStoredRefreshToken())")
//                            .font(.caption)
//                            .foregroundColor(.secondary)
//                    }
//                }
//                .padding()
//                .background(Color.blue.opacity(0.1))
//                .cornerRadius(10)
//                
//                // Test Buttons
//                VStack(spacing: 12) {
//                    Button(action: runAuthenticationTests) {
//                        HStack {
//                            if isRunningTests {
//                                ProgressView()
//                                    .scaleEffect(0.8)
//                            }
//                            Text(isRunningTests ? "Running Tests..." : "Run Authentication Tests")
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.blue)
//                        .foregroundColor(.white)
//                        .cornerRadius(10)
//                    }
//                    .disabled(isRunningTests)
//                    
//                    HStack(spacing: 12) {
//                        Button("Login with Tokens") {
//                            testLogin()
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.green)
//                        .foregroundColor(.white)
//                        .cornerRadius(8)
//                        .disabled(accessToken.isEmpty || refreshToken.isEmpty)
//                        
//                        Button("Test Refresh") {
//                            testRefreshToken()
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.orange)
//                        .foregroundColor(.white)
//                        .cornerRadius(8)
//                        .disabled(!authManager.isLoggedIn)
//                        
//                        Button("Logout") {
//                            testLogout()
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.red)
//                        .foregroundColor(.white)
//                        .cornerRadius(8)
//                    }
//                    
//                    Button("Clear Test Results") {
//                        testResults.removeAll()
//                    }
//                    .padding()
//                    .background(Color.gray)
//                    .foregroundColor(.white)
//                    .cornerRadius(8)
//                }
//                
//                // Test Results
//                if !testResults.isEmpty {
//                    VStack(alignment: .leading, spacing: 8) {
//                        Text("Test Results")
//                            .font(.headline)
//                        
//                        ScrollView {
//                            LazyVStack(alignment: .leading, spacing: 4) {
//                                ForEach(Array(testResults.enumerated()), id: \.offset) { index, result in
//                                    Text("\(index + 1). \(result)")
//                                        .font(.caption)
//                                        .padding(.horizontal, 8)
//                                        .padding(.vertical, 4)
//                                        .background(result.contains("✅") ? Color.green.opacity(0.2) : 
//                                                   result.contains("❌") ? Color.red.opacity(0.2) : Color.gray.opacity(0.1))
//                                        .cornerRadius(4)
//                                }
//                            }
//                        }
//                        .frame(maxHeight: 200)
//                    }
//                    .padding()
//                    .background(Color.gray.opacity(0.05))
//                    .cornerRadius(10)
//                }
//                
//                Spacer()
//            }
//            .padding()
//            .navigationTitle("Auth Tests")
//            .onAppear {
//                // Set some sample tokens for testing
//                accessToken = "sample_access_token_123"
//                refreshToken = "sample_refresh_token_456"
//            }
//        }
//    }
//    
//    private func runAuthenticationTests() {
//        isRunningTests = true
//        testResults.removeAll()
//        
//        Task {
//            await performAuthenticationTests()
//            await MainActor.run {
//                isRunningTests = false
//            }
//        }
//    }
//    
//    private func performAuthenticationTests() async {
//        addTestResult("🧪 Starting Authentication Test Suite")
//        
//        // Test 1: Initial state
//        addTestResult("Test 1: Initial authentication state")
//        addTestResult(authManager.isLoggedIn ? "❌ Should start logged out" : "✅ Correctly starts logged out")
//        
//        // Test 2: Login with tokens
//        addTestResult("Test 2: Login with access and refresh tokens")
//        authManager.login(accessToken: accessToken, refreshToken: refreshToken)
//        addTestResult(authManager.isLoggedIn ? "✅ Login successful" : "❌ Login failed")
//        
//        // Test 3: Token storage verification
//        addTestResult("Test 3: Token storage verification")
//        let storedAccess = getStoredAccessToken()
//        let storedRefresh = getStoredRefreshToken()
//        addTestResult(storedAccess == accessToken ? "✅ Access token stored correctly" : "❌ Access token storage failed")
//        addTestResult(storedRefresh == refreshToken ? "✅ Refresh token stored correctly" : "❌ Refresh token storage failed")
//        
//        // Test 4: Refresh token functionality
//        addTestResult("Test 4: Refresh token functionality")
//        do {
//            try await authManager.refreshAccessToken()
//            addTestResult("✅ Refresh token method executed without error")
//        } catch {
//            addTestResult("❌ Refresh token failed: \(error.localizedDescription)")
//        }
//        
//        // Test 5: Logout
//        addTestResult("Test 5: Logout functionality")
//        authManager.logout()
//        addTestResult(!authManager.isLoggedIn ? "✅ Logout successful" : "❌ Logout failed")
//        
//        // Test 6: Token cleanup verification
//        addTestResult("Test 6: Token cleanup verification")
//        let accessAfterLogout = getStoredAccessToken()
//        let refreshAfterLogout = getStoredRefreshToken()
//        addTestResult(accessAfterLogout.isEmpty ? "✅ Access token cleared" : "❌ Access token not cleared")
//        addTestResult(refreshAfterLogout.isEmpty ? "✅ Refresh token cleared" : "❌ Refresh token not cleared")
//        
//        addTestResult("🎉 Authentication test suite completed!")
//    }
//    
//    private func testLogin() {
//        guard !accessToken.isEmpty && !refreshToken.isEmpty else {
//            addTestResult("❌ Please enter both access and refresh tokens")
//            return
//        }
//        
//        authManager.login(accessToken: accessToken, refreshToken: refreshToken)
//        addTestResult(authManager.isLoggedIn ? "✅ Manual login successful" : "❌ Manual login failed")
//    }
//    
//    private func testRefreshToken() {
//        Task {
//            do {
//                try await authManager.refreshAccessToken()
//                await MainActor.run {
//                    addTestResult("✅ Refresh token test successful")
//                }
//            } catch {
//                await MainActor.run {
//                    addTestResult("❌ Refresh token test failed: \(error.localizedDescription)")
//                }
//            }
//        }
//    }
//    
//    private func testLogout() {
//        authManager.logout()
//        addTestResult(!authManager.isLoggedIn ? "✅ Manual logout successful" : "❌ Manual logout failed")
//    }
//    
//    private func addTestResult(_ result: String) {
//        DispatchQueue.main.async {
//            testResults.append(result)
//        }
//    }
//    
//    private func getStoredAccessToken() -> String {
//        return authManager.tokenConfig.getAccessToken() ?? ""
//    }
//    
//    private func getStoredRefreshToken() -> String {
//        return authManager.tokenConfig.getRefreshToken() ?? ""
//    }
//}
//
//struct AuthTestView_Previews: PreviewProvider {
//    static var previews: some View {
//        AuthTestView()
//    }
//}
