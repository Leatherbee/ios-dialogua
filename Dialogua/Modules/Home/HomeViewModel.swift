//
//  HomeViewModel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//

import Foundation
import SwiftData

@MainActor
final class HomeViewModel: ObservableObject{
    @Published private var levels: [Level] = []
    @Published var showSheet: Bool = false
    @Published var selectedLevel: Level?
    
    func getLevels(context: ModelContext) async {
        let levelService = LevelService(context: context)
        self.levels = try! await levelService.getLevels()
    }
    
    func getOddLevels() -> [Level] {
        return levels.filter { $0.levelNumber % 2 != 0 }
    }
    func getEvenLevels() -> [Level] {
        return levels.filter { $0.levelNumber % 2 == 0 }
    }
    
    func showSheets(level: Level){
        selectedLevel = level
        showSheet.toggle()
    }    
}
