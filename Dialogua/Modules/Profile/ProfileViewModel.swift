//
//  ProfileViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import Foundation
import SwiftData

class ProfileViewModel: ObservableObject {
    
    func goToBadgeDetail(router: NavigationRouter){
        router.navigate(to: .badge)
    }
    func goToStreak(router: NavigationRouter){
        router.navigate(to: .streak)
    }
    
    func logoutAttempt(authManager: AuthManager, context: ModelContext) async {
        do {
            try context.delete(model: UserProfile.self)

            try context.save()
            authManager.logout()
            print("🗑 Semua data lokal berhasil dihapus")
            
            
            print("✅ Logout berhasil, user state direset")
        } catch {
            print("❌ Error saat logout:", error)
        }
        
    }
}

