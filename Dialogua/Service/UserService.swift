//
//  UserService.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 21/09/25.
//

import Foundation
import SwiftData

@MainActor
class UserProfileService {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func createOrUpdateProfile(
        id: UUID = UUID(),
        firstName: String,
        lastName: String,
        email: String,
        currentLevel: Int
    ) async throws -> UserProfile {
        let descriptor = FetchDescriptor<UserProfile>()
        let existingProfiles = try? modelContext.fetch(descriptor)
        
        let profile: UserProfile
        if let existingProfile = existingProfiles?.first {
            profile = existingProfile
        } else {
            profile = UserProfile()
            modelContext.insert(profile)
        }
        
        // Update profile data
        profile.id = id
        profile.firstName = firstName
        profile.lastName = lastName
        profile.email = email
        profile.currentLevel = currentLevel
        
        try modelContext.save()
        return profile
    }
    
    // MARK: - Read
    
    /// Fetches the current user profile
    /// - Returns: The current user profile if it exists, nil otherwise
    func getCurrentProfile() throws -> UserProfile? {
        let descriptor = FetchDescriptor<UserProfile>()
        return try modelContext.fetch(descriptor).first
    }
    
    /// Fetches the current user's full name
    /// - Returns: A formatted full name string if profile exists, empty string otherwise
    func getFullName() -> String {
        guard let profile = try? getCurrentProfile() else { return "" }
        return "\(profile.firstName) \(profile.lastName)".trimmingCharacters(in: .whitespaces)
    }
    
    // MARK: - Delete
    
    /// Deletes the current user profile
    func deleteProfile() throws {
        guard let profile = try getCurrentProfile() else { return }
        modelContext.delete(profile)
        try modelContext.save()
    }
    
    // MARK: - Profile Image (Example of extending functionality)
    
    /// Saves profile image data (example implementation)
    func saveProfileImage(_ imageData: Data) throws {
        // In a real app, you might want to save this to disk or keychain
        // This is just a placeholder to show how you might extend the service
        UserDefaults.standard.set(imageData, forKey: "userProfileImage")
    }
    
    /// Loads profile image data (example implementation)
    func loadProfileImage() -> Data? {
        return UserDefaults.standard.data(forKey: "userProfileImage")
    }
}
