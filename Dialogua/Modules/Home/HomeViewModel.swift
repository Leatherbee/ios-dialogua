//
//  HomeViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//

import Foundation

@MainActor
final class HomeViewModel: ObservableObject{
    @Published private(set) var levels: [GetLevelsResponse] = []
    private let repository = LevelsRepository()
    func getLevels() async {
        await withCheckedContinuation { continuation in
            repository.get { result in
                switch result {
                case .success(let levels):
                    self.levels = levels
                    print("✅ Levels:", levels.map { $0.level })
                case .failure(let error):
                    print("❌", error)
                }
                continuation.resume()
            }
        }
    }
    
    func getOddLevels() -> [GetLevelsResponse] {
        return levels.filter { $0.level % 2 != 0 }
    }
    func getEvenLevels() -> [GetLevelsResponse] {
        return levels.filter { $0.level % 2 == 0 }
    }
}
