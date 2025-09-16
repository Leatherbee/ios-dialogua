import Foundation

class LevelProgress: ObservableObject {
    static let shared = LevelProgress()
    
    @Published var currentPart: Int = 1
    @Published var totalParts: Int = 3
    
    private init() {}
    
    func nextPart() {
        if currentPart < totalParts {
            currentPart += 1
        }
    }
    
    func reset() {
        currentPart = 1
    }
    
    var progress: Double {
        return Double(currentPart) / Double(totalParts)
    }
}
