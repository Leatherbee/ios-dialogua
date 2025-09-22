//
//  config.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//
import Foundation

@propertyWrapper
struct EnvironmentKey<T> {
    private let key: String
    private let defaultValue: T
    
    init(_ key: String, _ defaultValue: T) {
        self.key = key
        self.defaultValue = defaultValue
    }
    
    var wrappedValue: T {
        let env = ProcessInfo.processInfo.environment[key]
        
        switch T.self {
        case is URL.Type:
            return (env.flatMap { URL(string: $0) } as? T) ?? defaultValue
        case is Int.Type:
            return (env.flatMap { Int($0) } as? T) ?? defaultValue
        case is Bool.Type:
            return (env.flatMap { Bool($0.lowercased()) } as? T) ?? defaultValue
        default:
            return (env as? T) ?? defaultValue
        }
    }
}

struct AppConfig {
    @EnvironmentKey("API_URL", URL(string: "https://dialogua.site/")!)
    var apiURL: URL
    
    @EnvironmentKey("API_KEY", "defaultAPIKey")
    var apiKey: String
    
    @EnvironmentKey("FEATURE_FLAG", false)
    var isFeatureEnabled: Bool
}

