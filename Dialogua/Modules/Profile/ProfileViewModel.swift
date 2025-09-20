//
//  ProfileViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import Foundation

class ProfileViewModel: ObservableObject {
    
    func goToBadgeDetail(router: NavigationRouter){
        router.navigate(to: .badge)
    }
    func goToStreak(router: NavigationRouter){
        router.navigate(to: .streak)
    }
}

