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
        ScrollView {
            VStack(spacing: 20) {
                // Question
                Text(quiz.question)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                // Main Form Container
                VStack(spacing: 0) {
                    // Form Header
                    VStack(spacing: 12) {
                        HStack(spacing: 16) {
                            Image("lembaga-logo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Otoritas Transportasi Internasional,")
                                    .font(.footnote)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.black)
                                
                                Text("Departemen Registrasi Penumpang")
                                    .font(.footnote)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.black)
                            }
                        }
                        .padding(.top, 24)
                        .padding(.horizontal, 24)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Text("CUSTOMS DECLARATION (BC 2.2)")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                            .padding(.top, 8)
                        
                        Text("Penumpang wajib menyerahkan Customs Declaration pada setiap kedatangan")
                            .font(.footnote)
                            .fontWeight(.regular)
                            .foregroundColor(.black)
                            .frame(width: 294, height: 36)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                            .padding(.bottom, 16)
                    }
                    
                    // White Container for Form Fields
                    VStack(spacing: 24) {
                        ForEach(Array(leftItems.enumerated()), id: \.element.id) { index, item in
                            FormFieldRow(
                                question: item,
                                selectedAnswer: selectedAnswers[safe: index] ?? nil,
                                onTap: {
                                    removeAnswerFromSlot(at: index)
                                }
                            )
                        }
                    }
                    .padding(.vertical, 24)
                    .background(Color.white)
                    .cornerRadius(12, corners: [.bottomLeft, .bottomRight])
                }
                .background(Color.white)
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 2)
                .padding(.horizontal, 20)
                
                // Available Pills Section
                VStack(alignment: .leading, spacing: 12) {
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 8) {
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
                .padding(.bottom)
            }
            .background(Color(.systemGray6))
            .onAppear {
                setupQuiz()
            }
        }
        .scrollIndicators(.hidden)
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

// MARK: - Form Field Row Component (like in the image)
struct FormFieldRow: View {
    let question: MatchingPairs
    let selectedAnswer: MatchingPairs?
    let onTap: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            // Question Label
            Text(question.leftText)
                .font(.body)
                .fontWeight(.medium)
                .foregroundColor(.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            // Colon separator
            Text(":")
                .font(.body)
                .foregroundColor(.primary)
            
            // Answer Field
            HStack {
                if let answer = selectedAnswer {
                    // Selected answer (tappable to remove)
                    Button(action: onTap) {
                        Text(answer.rightText)
                            .font(.subheadline)
                            .fontWeight(.regular)
                            .foregroundColor(.black)
                            .padding(.vertical, 8)
                            .padding(.horizontal, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(Color.primary100)
                            )
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .buttonStyle(PlainButtonStyle())
                } else {
                    // Empty field with underline
                    Text("")
                        .font(.body)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .frame(minWidth: 150)
            .overlay(
                // Underline
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(selectedAnswer != nil ? .black : .gray.opacity(0.5)),
                alignment: .bottom
            )
        }
        .padding(.horizontal, 20)
    }
}

// MARK: - Tappable Pill Component
struct TappablePill: View {
    let item: MatchingPairs
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(item.rightText)
                .font(.subheadline)
                .fontWeight(.regular)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.white)
                )
                .foregroundColor(.black)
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

// MARK: - View Extension for Custom Corner Radius
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
