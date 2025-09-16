//
//  SelectDialogQuiz.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import SwiftUI

struct SelectDialogQuiz: View {
    @StateObject var vm: SelectDialogQuizViewModel = SelectDialogQuizViewModel(questions: SelectAnswerQuestion.dummyQuestionsForDialogue)
    
    var body: some View {
        VStack(spacing: 16) {
            if vm.isComplete {
                // TODO: Go into next question page
                VStack(spacing: 8) {
                    Text("Selesai!")
                        .font(.title2).bold()
                    Text("Skor: \(vm.correct)/\(vm.attempts)")
                    Button("Mulai lagi") { vm.restart() }
                        .buttonStyle(.borderedProminent)
                }
            } else if let q = vm.currentQuestion {
                Text(q.prompt)
                    .fontWeight(.regular)
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                ForEach(q.options) { option in
                    Button {
                        vm.selectOption(withId: option.id)
                    } label: {
                        HStack {
                            Text(option.text)
                                .foregroundStyle(Color.primary)
                            
                            Spacer()
                            
                            if vm.isLocked {
                                if option.id == q.correctOptionId {
                                    Image(systemName: "checkmark.circle")
                                } else if vm.selectedOptionId == option.id {
                                    Image(systemName: "xmark.circle")
                                }
                            }
                        }
                        .padding()
                        .background(
                            backgroundColor(q: q, optId: option.id, vm: vm)
                        )
                        .cornerRadius(8)
                    }
                    .disabled(vm.isLocked)
                }
                
                Button(vm.currentIndex == vm.questions.count - 1 ? "Selesai" : "Berikutnya") {
                    vm.next()
                }
                .frame(maxWidth: .infinity, maxHeight: 50)
//                .background(.purplePrimary)
                .foregroundStyle(.white)
                .cornerRadius(16)
                .disabled(!vm.isLocked)
            }
        }
        .padding()
    }
}

private func backgroundColor(q: SelectAnswerQuestion, optId: UUID, vm: SelectDialogQuizViewModel) -> Color {
    guard vm.isLocked else { return .gray.opacity(0.2) }
    if optId == q.correctOptionId { return .green }
    if vm.selectedOptionId == optId { return .red }
    return .gray.opacity(0.2)
}

#Preview {
    SelectDialogQuiz(vm: SelectDialogQuizViewModel.init(questions: SelectAnswerQuestion.dummyQuestionsForDialogue))
}

