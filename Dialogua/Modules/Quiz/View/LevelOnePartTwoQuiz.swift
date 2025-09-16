//
//  LevelOnePartTwoQuiz.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 16/09/25.
//

import SwiftUI
import AVKit

struct LevelOnePartTwoQuiz: View {
    @StateObject var vm = LevelOnePartTwoQuizViewModel(question: MultipleChoiceWithVideoQuestion.dummyVideoQuestions)
    @StateObject private var progress = LevelProgress.shared
    @EnvironmentObject private var navigation: QuizNavigationCoordinator
    
    @State private var showFeedbackSheet = false
    
    var body: some View {
        VStack(spacing: 16) {
            LevelProgressView()
                .padding(.top)
            
            LevelOnePartTwoQuizContentView(vm: vm, question: vm.question)
            
            Spacer()
        }
        .navigationTitle("Level 1 - Bagian \(progress.currentPart)")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            progress.currentPart = 1
            vm.start(question: MultipleChoiceWithVideoQuestion.dummyVideoQuestions)
        }
    }
}

struct LevelOnePartTwoQuizContentView: View {
    @ObservedObject var vm: LevelOnePartTwoQuizViewModel
    let question: MultipleChoiceWithVideoQuestion
    
    @State private var showFeedbackSheet = false
    
    var body: some View {
        VStack(spacing: 16) {
            videoPlayer
            questionText
            optionVerticalList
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
    
    private var videoPlayer: some View {
        if let url = Bundle.main.url(forResource: "level1part2", withExtension: "mp4") {
            return AnyView(
                VideoPlayer(player: AVPlayer(url: url))
                    .frame(width: 361, height: 283)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
            )
        } else {
            return AnyView(
                Text("Video not found")
                    .foregroundColor(.red)
                    .frame(width: 361, height: 283)
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 24))
            )
        }
    }
    
    private var questionText: some View {
        Text(question.prompt)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 18)
    }
    
    private var optionVerticalList: some View {
        VStack(spacing: 16) {
            ForEach(question.options) { option in
                optionButton(for: option)
            }
        }
        .padding(.horizontal, 18)
    }
    
    private func optionButton(for option: MultipleChoiceWithVideoOption) -> some View {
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
        q: MultipleChoiceWithVideoQuestion,
        optId: UUID,
        vm: LevelOnePartTwoQuizViewModel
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

struct LevelOnePartTwoOptionButtonView: View {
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
    LevelOnePartTwoQuiz()
}

