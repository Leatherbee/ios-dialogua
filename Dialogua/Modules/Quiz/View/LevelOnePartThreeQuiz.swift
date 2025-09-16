////
////  LevelOnePartThreeQuiz.swift
////  Dialogua
////
////  Created by Pramuditha Muhammad Ikhwan on 16/09/25.
////
//
//import SwiftUI
//
//struct LevelOnePartThreeQuiz: View {
//    @StateObject var vm = LevelOnePartOneQuizViewModel(question: MultipleChoiceWithImageQuestion.dummyQuestions)
//    @StateObject private var progress = LevelProgress.shared
//    @EnvironmentObject private var navigation: QuizNavigationCoordinator
//    
//    var body: some View {
//        VStack(spacing: 16) {
//            LevelProgressView()
//                .padding(.top)
//            
//            if vm.isComplete {
//                VStack(spacing: 20) {
//                    Text("Level Selesai!")
//                        .font(.title2).bold()
//                    Text("Skor Akhir: \(vm.correct)/\(vm.attempts)")
//                    
//                    Button("Kembali ke Menu") {
//                        progress.reset()
//                        navigation.popToRoot()
//                    }
//                    .buttonStyle(.borderedProminent)
//                    .padding()
//                }
//            } else if let q = vm.currentQuestion {
//                QuizContentView(vm: vm, question: q)
//            }
//            
//            Spacer()
//        }
//        .navigationTitle("Level 1 - Bagian \(progress.currentPart)")
//        .navigationBarTitleDisplayMode(.inline)
//        .onAppear {
//            progress.currentPart = 3
//        }
//    }
//    }
