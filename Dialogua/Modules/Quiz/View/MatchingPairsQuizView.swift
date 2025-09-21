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
    @State private var leftItems: [MatchingPairs] = [] // Questions (form slots)
    @State private var rightItems: [MatchingPairs] = [] // Available answers (pills)
    @State private var selectedAnswers: [MatchingPairs?] = [] // Ordered answers in form slots
    @State private var isCompleted: Bool = false
    
    var body: some View {
        VStack(spacing: 20) {
            // Question
            Text(quiz.question)
                .font(.title3)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            // Form Area with Slots
            VStack(spacing: 20) {
                // Form Slots (Top Area)
                VStack(alignment: .leading, spacing: 12) {
                    Text("Urutan jawaban:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    LazyVStack(spacing: 12) {
                        ForEach(Array(leftItems.enumerated()), id: \.element.id) { index, item in
                            FormSlot(
                                question: item,
                                selectedAnswer: selectedAnswers[safe: index] ?? nil,
                                slotNumber: index + 1,
                                onTap: {
                                    removeAnswerFromSlot(at: index)
                                }
                            )
                        }
                    }
                    .padding(.horizontal)
                }
                
                // Available Pills (Bottom Area)
                VStack(alignment: .leading, spacing: 12) {
                    Text("Pilih jawaban:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        ForEach(availablePills, id: \.id) { item in
                            TappablePill(
                                item: item,
                                onTap: {
                                    selectAnswer(item)
                                }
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
                    .foregroundColor(isAllSlotsFilled ? .white : .black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(isAllSlotsFilled ? Color.primary500 : Color.grey100)
                    .cornerRadius(16)
            }
            .disabled(!isAllSlotsFilled)
            .padding(.horizontal)
            .padding(.bottom, 34)
        }
        .onAppear {
            setupQuiz()
        }
    }
    
    // MARK: - Computed Properties
    
    private var isAllSlotsFilled: Bool {
        return selectedAnswers.count == leftItems.count &&
               selectedAnswers.allSatisfy { $0 != nil }
    }
    
    private var availablePills: [MatchingPairs] {
        return rightItems.filter { pill in
            !selectedAnswers.compactMap { $0 }.contains { $0.id == pill.id }
        }
    }
    
    // MARK: - Setup and Logic
    
    private func setupQuiz() {
        leftItems = quiz.matchingPairs // Questions (tidak di-shuffle)
        rightItems = quiz.matchingPairs.shuffled() // Answers (di-shuffle)
        selectedAnswers = Array(repeating: nil, count: leftItems.count)
        isCompleted = false
    }
    
    private func selectAnswer(_ answer: MatchingPairs) {
        // Cari slot kosong pertama atau slot yang sebelumnya diisi oleh pill yang sama
        if let existingIndex = selectedAnswers.firstIndex(where: { $0?.id == answer.id }) {
            // Jika pill ini sudah ada di slot, hapus dari slot tersebut
            selectedAnswers[existingIndex] = nil
        } else {
            // Cari slot kosong pertama
            if let emptyIndex = selectedAnswers.firstIndex(where: { $0 == nil }) {
                selectedAnswers[emptyIndex] = answer
            }
        }
    }
    
    private func removeAnswerFromSlot(at index: Int) {
        guard index < selectedAnswers.count else { return }
        selectedAnswers[index] = nil
    }
    
    private func checkAnswers() {
        guard isAllSlotsFilled else { return }
        
        var correctCount = 0
        let totalCount = leftItems.count
        
        for (index, selectedAnswer) in selectedAnswers.enumerated() {
            guard let answer = selectedAnswer,
                  index < leftItems.count else { continue }
            
            let question = leftItems[index]
            // Check if the selected answer matches the question (same pair)
            if question.id == answer.id {
                correctCount += 1
            }
        }
        
        let isCorrect = correctCount == totalCount
        orchestrator.submitAnswer(isCorrect: isCorrect)
    }
}

// MARK: - Form Slot Component
struct FormSlot: View {
    let question: MatchingPairs
    let selectedAnswer: MatchingPairs?
    let slotNumber: Int
    let onTap: () -> Void
    
    var body: some View {
        HStack {
            // Slot Number
            Text("\(slotNumber).")
                .font(.body)
                .fontWeight(.medium)
                .foregroundColor(.primary)
                .frame(width: 20, alignment: .leading)
            
            // Question
            Text(question.leftText)
                .font(.body)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            Spacer()
            
            Text(":")
                .font(.body)
                .foregroundColor(.primary)
            
            Spacer()
            
            // Answer slot or selected pill
            if let answer = selectedAnswer {
                // Show selected answer pill (tappable to remove)
                Button(action: onTap) {
                    Text(answer.rightText)
                        .font(.body)
                        .fontWeight(.medium)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.blue.opacity(0.2))
                                .stroke(Color.blue, lineWidth: 1.5)
                        )
                        .foregroundColor(.blue)
                }
                .buttonStyle(PlainButtonStyle())
            } else {
                // Empty slot
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.gray.opacity(0.1))
                    .frame(width: 120, height: 44)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(style: StrokeStyle(lineWidth: 1.5, dash: [5]))
                            .foregroundColor(Color.gray.opacity(0.3))
                    )
                    .overlay(
                        Text("Slot \(slotNumber)")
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
    }
}

// MARK: - Tappable Pill Component
struct TappablePill: View {
    let item: MatchingPairs
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(item.rightText)
                .font(.body)
                .fontWeight(.medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.green.opacity(0.1))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.green, lineWidth: 1.5)
                )
                .foregroundColor(.green)
        }
        .buttonStyle(PlainButtonStyle())
        .scaleEffect(1.0)
        .animation(.spring(response: 0.2), value: item.id)
    }
}

// MARK: - Array Extension for Safe Access
extension Array {
    subscript(safe index: Int) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}
