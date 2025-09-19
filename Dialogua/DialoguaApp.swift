//
//  DialoguaApp.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import SwiftUI

@main
struct DialoguaApp: App {
    @StateObject private var router = NavigationRouter()
    @StateObject private var authManager = AuthManager()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                if authManager.isLoggedIn {
                    TabView {
                        NavigationStack {
                            HomeView()
                                .navigationDestination(for: Route.self) { route in
                                    router.view(for: route)
                                        .environmentObject(router)
                                        .environmentObject(authManager)
                                }
                        }
                        .tabItem {
                            VStack {
                                Image("home")
                                    .renderingMode(.template)
                                Text("Home")
                            }
                        }
                        NavigationStack {
                            Text("Selamat Anda kenak prank")
                        }
                        .tabItem {
                            VStack {
                                Image("talk-with-ai")
                                    .renderingMode(.template)
                                Text("Talk With AI")
                            }
                        }
                        NavigationStack {
                            ProfileView()
                        }
                        .tabItem {
                            VStack {
                                Image("profile")
                                    .renderingMode(.template)
                                Text("Profile")
                            }
                        }
                    }
                    .tint(Color.primary500)
                    .environmentObject(router)
                    .environmentObject(authManager)
                } else {
                    OnboardingView()
                        .navigationDestination(for: Route.self) { route in
                            router.view(for: route)
                                .environmentObject(router)
                                .environmentObject(authManager)
                            
                        }
                }
            }
            
        }
        .environmentObject(router)
        .environmentObject(authManager)
    }
}
