//
//  MatchingPairsQuizView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//

import SwiftUI

struct MatchingPairsQuizView: View {
    let quiz: Quizzes
    @ObservedObject var orchestrator: QuizViewModel
    @State private var leftItems: [MatchingPairs] = [] // Questions (drop zones)
    @State private var rightItems: [MatchingPairs] = [] // Answers (draggable pills)
    @State private var matchedPairs: [UUID: UUID] = [:] // leftId: rightId
    @State private var draggedItem: MatchingPairs?
    @State private var isCompleted: Bool = false
    
    var body: some View {
        VStack(spacing: 20) {
            // Question
            Text(quiz.question)
                .font(.title3)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            // Drag and Drop Area
            VStack(spacing: 20) {
                // Drop Zones (Questions/Labels)
                VStack(alignment: .leading, spacing: 12) {
                    Text("Pasangkan dengan jawaban yang tepat:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(leftItems, id: \.id) { item in
                            DropZone(
                                item: item,
                                matchedRightItem: getMatchedRightItem(for: item.id),
                                onDrop: { droppedItem in
                                    handleDrop(droppedItem: droppedItem, targetItem: item)
                                }
                            )
                        }
                    }
                    .padding(.horizontal)
                }
                
                // Draggable Pills (Answers)
                VStack(alignment: .leading, spacing: 12) {
                    Text("Drag jawaban dari sini:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        ForEach(rightItems, id: \.id) { item in
                            DraggablePill(
                                item: item,
                                isMatched: matchedPairs.values.contains(item.id),
                                draggedItem: $draggedItem
                            )
                        }
                    }
                    .padding(.horizontal)
                }
            }
            
            Spacer()
            
            // Submit Button
            Button(action: checkAnswers) {
                Text("Submit Answer")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(isAllMatched ? .white : .black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(isAllMatched ? Color.primary500 : Color.grey100)
                    .cornerRadius(16)
            }
            .disabled(!isAllMatched)
            .padding(.horizontal)
            .padding(.bottom, 34)
        }
        .onAppear {
            setupQuiz()
        }
    }
    
    private var isAllMatched: Bool {
        return matchedPairs.count == leftItems.count
    }
    
    private func setupQuiz() {
        leftItems = quiz.matchingPairs // Questions (tidak di-shuffle)
        rightItems = quiz.matchingPairs.shuffled() // Answers (di-shuffle)
        matchedPairs.removeAll()
        isCompleted = false
    }
    
    private func getMatchedRightItem(for leftId: UUID) -> MatchingPairs? {
        guard let rightId = matchedPairs[leftId] else {
            return nil
        }
        return rightItems.first { $0.id == rightId }
    }
    
    private func handleDrop(droppedItem: MatchingPairs, targetItem: MatchingPairs) {
        // Remove any existing match for this right item (answer)
        if let existingLeftId = matchedPairs.first(where: { $0.value == droppedItem.id })?.key {
            matchedPairs.removeValue(forKey: existingLeftId)
        }
        
        // Remove any existing match for this left item (question)
        matchedPairs.removeValue(forKey: targetItem.id)
        
        // Create new match: question -> answer
        matchedPairs[targetItem.id] = droppedItem.id
        
        // Reset dragged item
        draggedItem = nil
    }
    
    private func checkAnswers() {
        guard isAllMatched else { return }
        
        var correctCount = 0
        let totalCount = leftItems.count
        
        for (leftId, rightId) in matchedPairs {
            if let leftItem = leftItems.first(where: { $0.id == leftId }),
               let rightItem = rightItems.first(where: { $0.id == rightId }),
               leftItem.id == rightItem.id { // Same pair
                correctCount += 1
            }
        }
        
        let isCorrect = correctCount == totalCount
        orchestrator.submitAnswer(isCorrect: isCorrect)
    }
}

// MARK: - Draggable Pill Component (Answers)
struct DraggablePill: View {
    let item: MatchingPairs
    let isMatched: Bool
    @Binding var draggedItem: MatchingPairs?
    
    var body: some View {
        Text(item.rightText) // Menampilkan jawaban
            .font(.body)
            .fontWeight(.medium)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isMatched ? Color.green.opacity(0.2) : Color.blue.opacity(0.1))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(isMatched ? Color.green : Color.blue, lineWidth: 1.5)
            )
            .foregroundColor(isMatched ? .green : .blue)
            .opacity(isMatched ? 0.6 : 1.0)
            .scaleEffect(draggedItem?.id == item.id ? 1.1 : 1.0)
            .animation(.spring(response: 0.3), value: draggedItem?.id == item.id)
            .draggable(MatchingPairDragItem(leftId: item.id)) {
                // Drag preview
                Text(item.rightText)
                    .font(.body)
                    .fontWeight(.medium)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.blue.opacity(0.3))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.blue, lineWidth: 1.5)
                    )
                    .foregroundColor(.blue)
                    .opacity(0.8)
            }
            .disabled(isMatched)
    }
}

// MARK: - Drop Zone Component (Questions)
struct DropZone: View {
    let item: MatchingPairs
    let matchedRightItem: MatchingPairs?
    let onDrop: (MatchingPairs) -> Void
    
    @State private var isTargeted = false
    
    var body: some View {
        HStack {
            // Question/Label
            Text(item.leftText) // Menampilkan pertanyaan
                .font(.body)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            Spacer()
            
            Text(":")
                .font(.body)
                .foregroundColor(.primary)
            
            Spacer()
            
            // Drop area or matched pill
            if let matchedItem = matchedRightItem {
                // Show matched answer pill
                Text(matchedItem.rightText)
                    .font(.body)
                    .fontWeight(.medium)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.green.opacity(0.2))
                            .stroke(Color.green, lineWidth: 1.5)
                    )
                    .foregroundColor(.green)
            } else {
                // Drop zone
                RoundedRectangle(cornerRadius: 20)
                    .fill(isTargeted ? Color.blue.opacity(0.2) : Color.gray.opacity(0.1))
                    .frame(width: 120, height: 44)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(style: StrokeStyle(lineWidth: 1.5, dash: [5]))
                            .foregroundColor(isTargeted ? Color.blue : Color.gray.opacity(0.3))
                    )
                    .overlay(
                        Text("Drop here")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    )
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
        .dropDestination(for: MatchingPairDragItem.self) { droppedItems, location in
            guard let dropped = droppedItems.first else { return false }
            // Attempt to find corresponding right item by dropped.leftId
            // We know `item` is a left item; need to find right item with dropped.leftId
            if let matchedRight = matchedRightItem, matchedRight.id == dropped.leftId {
                onDrop(matchedRight)
                return true
            }
            // If dropped id matches any of the rightItems, call onDrop with that MatchingPairs
            // Since `rightItems` is not accessible here, fallback to item if ids match (unlikely)
            // Alternative: create a proxy MatchingPairs with dropped.leftId and empty strings, just for id usage in onDrop
            if dropped.leftId == item.id {
                onDrop(item)
                return true
            }
            // Cannot resolve dropped item to a MatchingPairs here; best effort fallback
            // Create a temporary MatchingPairs with dropped.leftId and empty texts (only id matters in handleDrop)
            let proxy = MatchingPairs(id: dropped.leftId, leftText: "", rightText: "")
            onDrop(proxy)
            return true
        } isTargeted: { targeted in
            isTargeted = targeted
        }
    }
}

// MARK: - Lightweight drag item (Sendable & Codable)
struct MatchingPairDragItem: Codable, Transferable, Sendable, Hashable {
    let leftId: UUID

    static var transferRepresentation: some TransferRepresentation {
        CodableRepresentation(contentType: .data)
    }
}

