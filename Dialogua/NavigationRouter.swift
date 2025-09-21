//
//  NavigationRouter.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 18/09/25.
//

import SwiftUI
import SwiftData

enum Route: Hashable, Identifiable {
    var id: String { String(describing: self) }
    case login
    case register
    case home
    case levelDetail
    case profile
    case comingSoon
    case badge
    case streak
    case quiz(levelId: UUID)
    case roleplay(roleplayId: UUID)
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
    func view(for route: Route, context: ModelContext? = nil) -> some View {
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
        case .comingSoon:
            ComingSoonView()
        case .badge:
            BadgesView()
        case .streak:
            StreakView()
        case .quiz(let levelId):
            QuizViewWrapper(levelId: levelId)
        case .roleplay(let roleplayId):
            RoleplayView(roleplayId: roleplayId)
        }
    }
}

struct QuizViewWrapper: View {
    let levelId: UUID
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        UniversalQuizView(levelId: levelId, context: modelContext)
    }
}
