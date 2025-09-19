//
//  NavigationRouter.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import SwiftUI

enum Route: Hashable {
    case login
    case register
    case home
    case levelDetail
    case profile
}

class NavigationRouter: ObservableObject {
    @Published var path = NavigationPath()
    @Published var presentedSheet: Route?
    
    func navigate(to route: Route) {
        path.append(route)
    }
    
    func navigateBack() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func navigateToRoot() {
        path.removeLast(path.count)
    }
    
    func clearNavigate() {
        path = NavigationPath()
    }
    
    func presentSheet(_ route: Route) {
        presentedSheet = route
    }
    
    func dismissSheet() {
        presentedSheet = nil
    }
    
    @ViewBuilder
    func view(for route: Route) -> some View {
        switch route {
        case .login:
            LoginView()
        case .register:
            RegisterView()
        case .home:
            HomeView()
        case .levelDetail:
            LevelView()
        case .profile:
            ProfileView()
        }
    }
}
