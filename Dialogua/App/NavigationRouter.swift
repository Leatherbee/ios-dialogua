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
    case quiz(levelId: UUID, levelNumber: Int)
    case roleplay(roleplayId: UUID, levelNumber: Int)
    case callWithAIOnboarding
    case connectingToAI
    case talkWithAI
    case talkWithAIEnded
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
        case .quiz(let levelId, let levelNumber):
            QuizViewWrapper(levelId: levelId, levelNumber: levelNumber)
        case .roleplay(let roleplayId, let levelNumber):
            RoleplayView(roleplayId: roleplayId, levelNumber: levelNumber)
        case .callWithAIOnboarding:
            CallWithAIOnboardingView()
        case .connectingToAI:
            ConnectingToAIView()
        case .talkWithAI:
            TalkWithAIView()
        case .talkWithAIEnded:
            TalkWithAIEndedView()
        }
    }
}

struct QuizViewWrapper: View {
    let levelId: UUID
    let levelNumber: Int
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        UniversalQuizView(levelId: levelId, context: modelContext, levelNumber: levelNumber)
    }
}
