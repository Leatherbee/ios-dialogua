//
//  MatchQuizViewModel.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import Foundation

class MatchQuizViewModel: ObservableObject {
    @Published var leftItems: [UUID: String] = [:]   // id → imageName
    @Published var rightItems: [UUID: String] = [:] // id → text
    
    @Published var selectedLeft: UUID?
    @Published var selectedRight: UUID?
    
    @Published var matchedLeft: Set<UUID> = []
    @Published var matchedRight: Set<UUID> = []
    
    @Published var attempts: Int = 0
    @Published var correct: Int = 0
    
    var pairs: [ImageToAnswerPair] = []
    private var pairLinks: [UUID: UUID] = [:]
    
    init(pairs: [ImageToAnswerPair]) {
        startRound(pairs: pairs)
    }
    
    func startRound(pairs: [ImageToAnswerPair]) {
        self.pairs = pairs
        matchedLeft.removeAll()
        matchedRight.removeAll()
        attempts = 0
        correct = 0
        selectedLeft = nil
        selectedRight = nil
        
        leftItems.removeAll()
        rightItems.removeAll()
        pairLinks.removeAll()
        
        for pair in pairs {
            let leftId = UUID()
            let rightId = UUID()
            leftItems[leftId] = pair.imageName
            rightItems[rightId] = pair.text
            pairLinks[leftId] = rightId
        }
        
        leftItems = Dictionary(uniqueKeysWithValues: leftItems.shuffled())
        rightItems = Dictionary(uniqueKeysWithValues: rightItems.shuffled())
    }
    
    func selectLeft(_ id: UUID) {
        guard !matchedLeft.contains(id) else { return }
        selectedLeft = (selectedLeft == id) ? nil : id
        validateIfReady()
    }
    
    func selectRight(_ id: UUID) {
        guard !matchedRight.contains(id) else { return }
        selectedRight = (selectedRight == id) ? nil : id
        validateIfReady()
    }
    
    private func validateIfReady() {
        guard let l = selectedLeft, let r = selectedRight else { return }
        attempts += 1
        if pairLinks[l] == r {
            correct += 1
            matchedLeft.insert(l)
            matchedRight.insert(r)
            selectedLeft = nil
            selectedRight = nil
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.selectedRight = nil
            }
        }
    }
    
    var isComplete: Bool {
        matchedLeft.count == leftItems.count
    }
}
