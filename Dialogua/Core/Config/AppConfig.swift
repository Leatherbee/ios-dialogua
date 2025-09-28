//
//  AppConfig.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 28/09/25.
//

import Foundation

struct AppConfig {
    @EnvironmentKey("API_URL", URL(string: "https://dialogua.site")!)
    var apiURL: URL
    
    @EnvironmentKey("API_KEY", "defaultAPIKey")
    var apiKey: String
    
    @EnvironmentKey("FEATURE_FLAG", false)
    var isFeatureEnabled: Bool
}
