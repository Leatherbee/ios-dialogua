//
//  RoleplayViewModel.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 22/09/25.
//

import Foundation
import SwiftUI
import AVFoundation
import AVKit
import SwiftData

enum RoleplayState {
    case loading
    case npcTurn
    case userTurn
    case completed
    case error
}

@MainActor
class RoleplayViewModel: ObservableObject {
    private let contentRepository = ContentTypeRepository()
    private let roleplayId: UUID
    
    @Published var state: RoleplayState = .loading
    @Published var allTurns: [Turn] = []
    @Published var currentTurnIndex: Int = 0
    @Published var userMessage: String = ""
    @Published var isMatched: Bool = false
    @Published var feedback: String = ""
    @Published var showFeedback: Bool = false
    @Published var feedbackType: FeedbackType = .correct
    @Published var player: AVPlayer?
    @Published var isShowingIntro: Bool = true
    
    var currentTurn: Turn? {
        guard currentTurnIndex < allTurns.count else { return nil }
        return allTurns[currentTurnIndex]
    }
    
    var expectedUserResponse: String {
        // Cari user turn yang sesuai dengan turn order saat ini
        if let userTurn = allTurns.first(where: { $0.speaker == "user" && $0.turnOrder == currentUserTurnOrder }) {
            return userTurn.message
        }
        return "Respond to what the NPC just said"
    }
    
    var currentUserTurnOrder: Int {
        guard let currentTurn = currentTurn else { return 2 }
        return currentTurn.turnOrder + 1
    }
    
    var isLastTurn: Bool {
        return currentTurnIndex >= allTurns.filter { $0.speaker == "npc" }.count - 1
    }
    
    init(roleplayId: UUID) {
        self.roleplayId = roleplayId
    }
    
    func loadRoleplay(context: ModelContext) async {
        do {
            let descriptor = FetchDescriptor<Roleplay>(
                predicate: #Predicate<Roleplay> { $0.id == roleplayId }
            )
            
            if let roleplay = try context.fetch(descriptor).first {
                // Gunakan data dari Core Data
                self.allTurns = roleplay.turns.sorted { $0.turnOrder < $1.turnOrder }
                // Langsung ke NPC turn pertama dengan popup
                self.startRoleplay()
            } else {
                // Fallback ke API jika tidak ditemukan di Core Data
                await loadFromAPI()
            }
        } catch {
            print("Error loading roleplay from Core Data: \(error)")
            await loadFromAPI()
        }
    }
    
    private func loadFromAPI() async {
        await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
            contentRepository.getNpcTurns(roleplayId) { [weak self] result in
                guard let self = self else {
                    continuation.resume()
                    return
                }
                
                switch result {
                case .success(let response):
                    print("✅ Successfully loaded \(response.npcTurns.count) NPC turns")
                    
                    // Convert API response to Turn objects
                    let npcTurns = response.npcTurns.map { npcTurn in
                        Turn(
                            id: npcTurn.id,
                            turnOrder: npcTurn.turnOrder,
                            speaker: npcTurn.speaker,
                            message: npcTurn.message,
                            videoUrl: npcTurn.videoUrl
                        )
                    }
                    
                    self.allTurns = npcTurns.sorted { $0.turnOrder < $1.turnOrder }
                    // Langsung ke NPC turn pertama dengan popup
                    self.startRoleplay()
                    continuation.resume()
                    
                case .failure(let error):
                    print("Error loading NPC turns: \(error)")
                    self.state = .error
                    continuation.resume()
                }
            }
        }
    }
    
    func startRoleplay() {
        // Mulai dengan NPC turn pertama dan popup akan ditampilkan
        if let firstNpcTurn = allTurns.first(where: { $0.speaker == "npc" }) {
            if let index = allTurns.firstIndex(where: { $0.id == firstNpcTurn.id }) {
                currentTurnIndex = index
                state = .npcTurn
                isShowingIntro = true // Popup akan muncul di NPC turn
                playCurrentVideo()
            }
        }
    }
    
    func dismissIntro() {
        isShowingIntro = false
        playCurrentVideo()
    }
    
    func playCurrentVideo() {
        guard let currentTurn = currentTurn,
              let videoUrlString = currentTurn.videoUrl,
              let videoUrl = URL(string: videoUrlString) else {
            // Jika tidak ada video, langsung ke user turn
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.state = .userTurn
            }
            return
        }
        
        player = AVPlayer(url: videoUrl)
        player?.play()
        
        // Monitor ketika video selesai
        NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player?.currentItem,
            queue: .main
        ) { _ in
            self.state = .userTurn
        }
    }
    
    func sendUserSpeech(message: String) async {
        // Prevent multiple calls
        guard !showFeedback else {
            print("DEBUG: Already processing feedback, ignoring duplicate call")
            return
        }
        
        userMessage = message
        
        // Debug logging untuk melihat data yang dikirim
        print("=== DEBUG SPEECH VALIDATION ===")
        print("Expected Response: '\(expectedUserResponse)'")
        print("User Speech: '\(message)'")
        print("Current Turn Order: \(currentUserTurnOrder)")
        print("Roleplay ID: \(roleplayId)")
        print("Current State: \(state)")
        print("================================")
        
        await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
            contentRepository.sendUserMessage(roleplayId, message: message, turnOrder: currentUserTurnOrder) { [weak self] result in
                guard let self = self else {
                    continuation.resume()
                    return
                }
                
                switch result {
                case .success(let response):
                    // Debug logging untuk response dari server
                    print("=== SERVER RESPONSE ===")
                    print("Is Matched: \(response.isMatched)")
                    print("Feedback: '\(response.metadata.feedback)'")
                    print("Expected Vocab Matched: \(response.metadata.expectedVocabMatched)")
                    print("Hints Used: \(response.metadata.hintsUsed)")
                    print("=======================")
                    
                    self.isMatched = response.isMatched
                    self.feedback = response.metadata.feedback
                    self.feedbackType = response.isMatched ? .correct : .incorrect
                    self.showFeedback = true
                    
                    // Remove auto-proceed, let user control via feedback sheet
                    
                case .failure(let error):
                    print("Error sending user message: \(error)")
                    self.feedback = "Terjadi kesalahan. Silakan coba lagi."
                    self.feedbackType = .incorrect
                    self.showFeedback = true
                }
                
                continuation.resume()
            }
        }
    }
    
    func proceedToNextTurn() {
        showFeedback = false
        
        // Cari NPC turn berikutnya
        let npcTurns = allTurns.filter { $0.speaker == "npc" }
        let currentNpcIndex = npcTurns.firstIndex { $0.id == currentTurn?.id } ?? -1
        
        if currentNpcIndex + 1 < npcTurns.count {
            // Ada NPC turn berikutnya
            let nextNpcTurn = npcTurns[currentNpcIndex + 1]
            if let nextIndex = allTurns.firstIndex(where: { $0.id == nextNpcTurn.id }) {
                currentTurnIndex = nextIndex
                state = .npcTurn
                playCurrentVideo()
            }
        } else {
            // Roleplay selesai
            state = .completed
        }
    }
    
    func retryCurrentTurn() {
        state = .userTurn
    }
}
