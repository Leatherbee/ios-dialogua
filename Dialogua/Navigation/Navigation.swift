//
//  Navigation.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 17/09/25.
//

import SwiftUI

enum Route: Hashable {
    case home
    case levelOnePartOne
    case levelOnePartTwo
    case levelOnePartThree
    case finishQuiz
    case talkWithAI
}

class Navigation: ObservableObject {
    @Published var path = NavigationPath()
    @Published var currentRoute: Route? = .home
    
    private var routeStack: [Route] = [.home]
    
    func navigate(to route: Route) {
        path.append(route)
        routeStack.append(route)
        currentRoute = route
        
        print("\n=== Path Count nav ===")
        print("Current path count is: \(path.count)")
        
        print("\n===Navigation Debug===")
        print("Navigating to \(route)")
    }
    
    func goBack() {
        guard !routeStack.isEmpty else { return }
        routeStack.removeLast()
        path.removeLast()
        currentRoute = routeStack.last ?? .home
        print(routeStack.last ?? .home)
        
        print("\n=== Path Count back ===")
        print("Current path count is: \(path.count)")
        
        print("Going back to \(currentRoute ?? .home)")
    }
    
    func reset() {
        path = NavigationPath()
        routeStack = [.home]
        currentRoute = .home
        
        print("Resetting to \(currentRoute ?? .home)")
    }
    
    func popToHome() {
        while routeStack.last != .home {
            if !routeStack.isEmpty {
                routeStack.removeLast()
                path.removeLast()
            } else {
                break
            }
        }
        currentRoute = .home
    }
}
