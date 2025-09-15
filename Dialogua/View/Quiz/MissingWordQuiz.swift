//
//  MissingItems.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import SwiftUI

struct MissingWordQuiz: View {
    @StateObject var vm: MissingWordQuizViewModel = MissingWordQuizViewModel(questions: Question.dummyQuestions)
    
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
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(minimum: 100)), count: 2)) {
                    ForEach(q.options) { index in
                        Button {
                            vm.selectOption(withId: index.id)
                        } label: {
                            HStack {
                                Text(index.text)
                                    .foregroundStyle(Color.primary)
                                    .fontWeight(.regular)
                                Spacer()
                                
                                if vm.isLocked {
                                    if index.id == q.correctOptionId {
                                        Image(systemName: "checkmark.circle")
                                            .foregroundStyle(.green)
                                    } else if vm.selectedOptionId == index.id {
                                        Image(systemName: "xmark.circle")
                                            .foregroundStyle(.red)
                                    }
                                }
                            }
                            .padding()
                            .background(
                                backgroundColor(q: q, optId: index.id, vm: vm)
                            )
                            .cornerRadius(8)
                        }
                        .disabled(vm.isLocked)
                    }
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
    
    private func backgroundColor(q: Question, optId: UUID, vm: MissingWordQuizViewModel) -> Color {
        guard vm.isLocked else { return .gray.opacity(0.2) }
        if optId == q.correctOptionId { return .green }
        if vm.selectedOptionId == optId { return .red }
        return .gray.opacity(0.2)
    }
}

#Preview {
    MissingWordQuiz(vm: MissingWordQuizViewModel.init(questions: Question.dummyQuestions))
}
