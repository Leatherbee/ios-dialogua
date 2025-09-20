//
//  DialoguaApp.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//
import SwiftUI
import SwiftData

@main
struct DialoguaApp: App {
    @StateObject private var router = NavigationRouter()
    @StateObject private var authManager = AuthManager()
    @State private var token = TokenConfig()
    @State private var showSplash = true
    @AppStorage("hasFetchedData") private var hasFetchedData: Bool = false
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([ Level.self, Quizz.self, Program.self ])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        return try! ModelContainer(for: schema, configurations: [config])
    }()
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                ZStack {
                    if showSplash {
                        SplashView()
                            .transition(.opacity)
                    } else {
                        mainTabView
                            .transition(.opacity)
                    }
                }
                .navigationDestination(for: Route.self) { route in
                    router.view(for: route)
                }
            }
            .sheet(item: $router.presentedSheet) { route in
                router.view(for: route)
            }
            .animation(.easeOut(duration: 0.5), value: showSplash)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    showSplash = false
                }
            }
            .environmentObject(router)
            .environmentObject(authManager)
        }
        .modelContainer(sharedModelContainer)
    }

    private var mainTabView: some View {
        TabView {
            HomeView()
                .tabItem {
                    VStack {
                        Image("home")
                            .renderingMode(.template)
                        Text("Home")
                    }
                }
            CallWithAiView()
                .tabItem {
                    VStack {
                        Image("talk-with-ai")
                            .renderingMode(.template)
                        Text("Talk With AI")
                    }
                }
            ProfileView()
                .tabItem {
                    VStack {
                        Image("profile")
                            .renderingMode(.template)
                        Text("Profile")
                    }
                }
        }
        .tint(Color.primary500)
    }
}

