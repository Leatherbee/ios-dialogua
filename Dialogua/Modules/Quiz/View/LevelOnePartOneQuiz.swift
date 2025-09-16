//
//  MissingItems.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import SwiftUI

struct LevelOnePartOneQuiz: View {
    @StateObject var vm = LevelOnePartOneQuizViewModel(question: MultipleChoiceWithImageQuestion.dummyQuestions)
    @StateObject private var progress = LevelProgress.shared
    @EnvironmentObject private var navigation: QuizNavigationCoordinator
    
    
    var body: some View {
        VStack(spacing: 16) {
            LevelProgressView()
                .padding(.top)
            
            QuizContentView(vm: vm, question: vm.question)
            
            Spacer()
        }
        .navigationTitle("Level 1 - Bagian \(progress.currentPart)")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            progress.currentPart = 1
            vm.start(question: MultipleChoiceWithImageQuestion.dummyQuestions)
        }
    }
}

struct QuizContentView: View {
    @ObservedObject var vm: LevelOnePartOneQuizViewModel
    let question: MultipleChoiceWithImageQuestion
    
    @State private var showFeedbackSheet = false
    
    var body: some View {
        VStack(spacing: 16) {
            questionImage
            questionText
            optionGrid
            Spacer()
            Spacer()
            
            checkButton
        }
        .sheet(isPresented: $showFeedbackSheet) {
            VStack {
                if vm.correctSelected {
                    AlertSuccess {
                        showFeedbackSheet = false
                    }
                } else {
                    AlertFailed {
                        vm.retry()
                        showFeedbackSheet = false
                    }
                }
            }
            .presentationDetents([.height(150)])
            .interactiveDismissDisabled()
        }
    }
    
    private var questionImage: some View {
        Image(question.imageName)
            .resizable()
            .frame(width: 361, height: 283)
            .clipShape(RoundedRectangle(cornerRadius: 24))
    }
    
    private var questionText: some View {
        Text(question.prompt)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 18)
    }
    
    private var optionGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(minimum: 100)), count: 2)) {
            ForEach(question.options) { option in
                optionButton(for: option)
            }
        }
        .padding(.horizontal, 18)
    }
    
    private func optionButton(for option: MultipleChoiceWithImageOption) -> some View {
        let colors = optionColors(q: question, optId: option.id, vm: vm)
        let isSelected = vm.selectedOptionId == option.id
        let isCorrectAnswer = option.id == question.correctOptionId
        
        let showAsCorrect = isSelected && vm.isChecked && isCorrectAnswer
        let showAsIncorrect = isSelected && vm.isChecked && !isCorrectAnswer
        
        let isDisabled = vm.isChecked
        
        return Button {
            vm.selectOption(withId: option.id)
        } label: {
            OptionButtonView(
                text: option.text,
                isCorrect: showAsCorrect,
                isWrong: showAsIncorrect,
                isChecked: vm.isChecked,
                isSelected: isSelected,
                colors: colors
            )
        }
        .disabled(isDisabled)
    }
    
    private var checkButton: some View {
        Button {
            vm.checkAnswer()
            showFeedbackSheet = true
        } label: {
            Text("Cek Jawaban")
                .frame(maxWidth: .infinity, maxHeight: 50)
                .background(vm.selectedOptionId != nil ? Color.purple : Color.gray.opacity(0.3))
                .foregroundColor(.white)
                .cornerRadius(16)
                .padding()
        }
        .disabled(vm.selectedOptionId == nil)
    }
    
    private var feedbackSection: some View {
        Group {
            if vm.correctSelected {
                AlertSuccess {
                    // TODO: navigation
                }
            } else {
                AlertFailed {
                    vm.retry()
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
    
    private func optionColors(
        q: MultipleChoiceWithImageQuestion,
        optId: UUID,
        vm: LevelOnePartOneQuizViewModel
    ) -> (background: Color, text: Color) {
        if optId == q.correctOptionId && vm.selectedOptionId == q.correctOptionId {
            return (.green, .white)
        }
        else if vm.selectedOptionId == optId && vm.isChecked {
            return (.red, .white)
        }
        return (.gray.opacity(0.2), .primary)
    }
}

struct OptionButtonView: View {
    let text: String
    let isCorrect: Bool
    let isWrong: Bool
    let isChecked: Bool
    let isSelected: Bool
    let colors: (background: Color, text: Color)
    
    var body: some View {
        HStack {
            Text(text)
                .foregroundStyle(
                    (isChecked && isCorrect) || (isSelected && !isChecked)
                    ? .white
                    : colors.text
                )
                .fontWeight(.regular)
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(backgroundColor())
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(borderColor(), lineWidth: 1)
        )
    }
    
    private func backgroundColor() -> Color {
        if isChecked {
            if isCorrect { return .green }
            if isWrong { return .red }
        } else if isSelected {
            return .purple
        }
        return .clear
    }
    
    private func borderColor() -> Color {
        if isChecked {
            if isCorrect { return .green }
            if isWrong { return .red }
        } else if isSelected {
            return .purple
        }
        return Color.gray.opacity(0.4)
    }
}

#Preview {
    LevelOnePartOneQuiz()
}
