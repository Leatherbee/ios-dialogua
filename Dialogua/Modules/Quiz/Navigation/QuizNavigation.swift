import SwiftUI

enum QuizRoute: Hashable {
    case partOne
    case partTwo
    case partThree
}

class QuizNavigationCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    
    func navigate(to route: QuizRoute) {
        path.append(route)
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
