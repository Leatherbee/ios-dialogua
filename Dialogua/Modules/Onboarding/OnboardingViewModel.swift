//
//  OnboardingViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import Foundation
import SwiftUI

class OnboardingViewModel: ObservableObject {
    
    func goToLogin(router: NavigationRouter){
        router.navigate(to: .login)
    }
    
    func goToRegister(router: NavigationRouter){
        router.navigate(to: .register)
    }
    
}
