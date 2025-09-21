////
////  MissingItems.swift
////  Spech
////
////  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
////
//
//import SwiftUI
//
//struct MultipleChoiceQuiz: View {
//    @StateObject var vm = MultipleChoiceQuizViewModel(questions: MultipleChoiceWithImageQuestion.dummyQuestions)
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 16) {
//                if vm.isComplete {
//                    QuizCompleteView(vm: vm)
//                } else if let q = vm.currentQuestion {
//                    QuizContentView(vm: vm, question: q)
//                }
//            }
//            .navigationTitle("Level 1")
//            .navigationBarTitleDisplayMode(.inline)
//        }
//    }
//}
//
//struct QuizCompleteView: View {
//    @ObservedObject var vm: MultipleChoiceQuizViewModel
//    
//    var body: some View {
//        VStack(spacing: 8) {
//            Text("Selesai!")
//                .font(.title2).bold()
//            Text("Skor: \(vm.correct)/\(vm.attempts)")
//            
//            Button("Mulai lagi") {
//                vm.restart()
//            }
//            .buttonStyle(.borderedProminent)
//        }
//    }
//}
//
//struct QuizContentView: View {
//    @ObservedObject var vm: MultipleChoiceQuizViewModel
//    let question: MultipleChoiceWithImageQuestion
//    
//    var body: some View {
//        VStack(spacing: 16) {
//            progressBar
//            questionImage
//            questionText
//            optionGrid
//            Spacer()
//            
//            if vm.isChecked, let currentQ = vm.currentQuestion,
//               vm.selectedOptionId == currentQ.correctOptionId {
//                feedbackSection
//            } else {
//                nextButton
//            }
//        }
//        .padding(.horizontal, 18)
//    }
//
//    
//    // MARK: - Subviews
//    private var progressBar: some View {
//        ProgressView(value: Double(vm.currentIndex + 1) / Double(vm.questions.count))
//            .frame(width: 205, height: 6)
//            .progressViewStyle(LinearProgressViewStyle(tint: .primary))
//    }
//    
//    private var questionImage: some View {
//        Image(question.imageName)
//            .resizable()
//            .frame(width: 361, height: 283)
//            .clipShape(RoundedRectangle(cornerRadius: 24))
//    }
//    
//    private var questionText: some View {
//        Text(question.prompt)
//            .fontWeight(.semibold)
//            .frame(maxWidth: .infinity)
//            .padding(8)
//    }
//    
//    private var optionGrid: some View {
//        LazyVGrid(columns: Array(repeating: GridItem(.flexible(minimum: 100)), count: 2)) {
//            ForEach(question.options) { option in
//                optionButton(for: option)
//            }
//        }
//    }
//    
//    private func optionButton(for option: MultipleChoiceWithImageOption) -> some View {
//        let isCorrect = option.id == question.correctOptionId
//        let isWrong = vm.selectedOptionId == option.id && option.id != question.correctOptionId
//        let isSelected = vm.selectedOptionId == option.id
//        let colors = optionColors(q: question, optId: option.id, vm: vm)
//        
//        return Button {
//            vm.selectOption(withId: option.id)
//        } label: {
//            OptionButtonView(
//                text: option.text,
//                isCorrect: isCorrect,
//                isWrong: isWrong,
//                isChecked: vm.isChecked,
//                isSelected: isSelected,
//                colors: colors
//            )
//        }
//        .disabled(vm.isLocked)
//    }
//    
//    private var nextButton: some View {
//        Button {
//            if !vm.isChecked {
//                vm.checkanswer()
//            } else {
//                vm.next()
//            }
//        } label: {
//            Text(vm.isChecked ?
//                 (vm.currentIndex == vm.questions.count - 1 ? "Selesai" : "Berikutnya")
//                 : "Cek Jawaban")
//                .frame(maxWidth: .infinity, maxHeight: 50)
//                .background(Color.purple)
//                .foregroundColor(.white)
//                .cornerRadius(16)
//                .padding()
//        }
//        .disabled(vm.selectedOptionId == nil)
//    }
//    
//    private var feedbackSection: some View {
//        VStack(spacing: 16) {
//            HStack(spacing: 8) {
//                Image(systemName: "checkmark.circle")
//                    .foregroundColor(.black)
//                Text("You're Great!")
//                    .fontWeight(.semibold)
//                Spacer()
//            }
//            .frame(maxWidth: .infinity, alignment: .leading)
//            
//            Button {
//                if vm.currentIndex == vm.questions.count - 1 {
//                    vm.quizFinished = true
//                } else {
//                    vm.next()
//                }
//            } label: {
//                Text("Next")
//                    .frame(maxWidth: .infinity, minHeight: 50)
//                    .background(Color.green)
//                    .foregroundColor(.white)
//                    .cornerRadius(12)
//            }
//        }
//        .padding()
//        .background(Color.green.opacity(0.3))
//    }
//
//
//    
//    // MARK: - Logic
//    private func buttonBackgroundColor() -> Color {
//        if !vm.isChecked { return .purple }
//        if let currentQ = vm.currentQuestion, let selectedId = vm.selectedOptionId {
//            return selectedId == currentQ.correctOptionId ? .green : .red
//        }
//        return .purple
//    }
//    
//    private func optionColors(q: MultipleChoiceWithImageQuestion, optId: UUID, vm: MultipleChoiceQuizViewModel) -> (background: Color, text: Color) {
//        if !vm.isChecked {
//            return vm.selectedOptionId == optId ? (.purple, .white) : (.gray.opacity(0.2), .primary)
//        } else {
//            if optId == q.correctOptionId { return (.green, .white) }
//            if vm.selectedOptionId == optId { return (.red, .white) }
//            return (.gray.opacity(0.2), .primary)
//        }
//    }
//}
//
//struct OptionButtonView: View {
//    let text: String
//    let isCorrect: Bool
//    let isWrong: Bool
//    let isChecked: Bool
//    let isSelected: Bool
//    let colors: (background: Color, text: Color)
//    
//    var body: some View {
//        HStack {
//            Text(text)
//                .foregroundStyle(isSelected && !isChecked ? .white : colors.text)
//                .fontWeight(.regular)
//            
//            Spacer()
//            
//            if isChecked {
//                if isCorrect {
//                    Image(systemName: "checkmark.circle")
//                        .foregroundStyle(.green)
//                } else if isWrong {
//                    Image(systemName: "xmark.circle")
//                        .foregroundStyle(.red)
//                }
//            }
//        }
//        .padding()
//        .frame(maxWidth: .infinity, minHeight: 44)
//        .background(
//            RoundedRectangle(cornerRadius: 12)
//                .fill(isSelected && !isChecked ? Color.purple : Color.clear)
//        )
//        .overlay(
//            RoundedRectangle(cornerRadius: 12)
//                .stroke(isSelected && !isChecked ? Color.purple : Color.gray.opacity(0.4), lineWidth: 1)
//        )
//    }
//}
//
//#Preview {
//    MultipleChoiceQuiz(vm: MultipleChoiceQuizViewModel.init(questions: MultipleChoiceWithImageQuestion.dummyQuestions))
//}
