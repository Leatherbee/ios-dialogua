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
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([ Level.self, Quizz.self, Program.self, Quizzes.self, Options.self, MatchingPairs.self, Medias.self, Program.self, UserProfile.self, UserActivity.self ])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        return try! ModelContainer(for: schema, configurations: [config])
    }()
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
    
    
}


