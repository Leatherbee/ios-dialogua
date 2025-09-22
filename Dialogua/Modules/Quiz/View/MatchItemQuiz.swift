////
////  MatchQuizView.swift
////  Spech
////
////  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
////
//
//import SwiftUI
//
//struct MatchItemQuiz: View {
//    @StateObject var vm = MatchQuizViewModel(pairs: [
//        ImageToAnswerPair(imageName: "sun.max.fill", text: "Selamat Siang"),
//        ImageToAnswerPair(imageName: "cloud.sun.fill", text: "Selamat Pagi"),
//        ImageToAnswerPair(imageName: "sun.horizon.fill", text: "Selamat Sore"),
//        ImageToAnswerPair(imageName: "moon.fill", text: "Selamat Malam")
//    ])
//    
//    var body: some View {
//        VStack {
//            Text("Match the picture with the correct greeting")
//                .font(.headline)
//            
//            HStack(alignment: .top) {
//                VStack {
//                    ForEach(Array(vm.leftItems.keys), id: \.self) { id in
//                        let isMatched = vm.matchedLeft.contains(id)
//                        let isSelected = vm.selectedLeft == id
//                        Button {
//                            vm.selectLeft(id)
//                        } label: {
//                            Image(systemName: vm.leftItems[id]!)
//                                .resizable()
//                                .scaledToFit()
//                                .frame(width: 50, height: 50)
//                                .padding()
//                                .background(isMatched ? Color.green.opacity(0.5)
//                                            : isSelected ? Color.blue.opacity(0.3)
//                                            : Color.gray.opacity(0.1))
//                                .clipShape(RoundedRectangle(cornerRadius: 12))
//                        }
//                        .disabled(isMatched)
//                    }
//                }
//                .padding(.horizontal)
//                
//                VStack {
//                    ForEach(Array(vm.rightItems.keys), id: \.self) { id in
//                        let isMatched = vm.matchedRight.contains(id)
//                        let isSelected = vm.selectedRight == id
//                        Button {
//                            vm.selectRight(id)
//                        } label: {
//                            Text(vm.rightItems[id]!)
//                                .padding()
//                                .frame(width: 240, height: 82)
//                                .background(isMatched ? Color.green.opacity(0.5)
//                                            : isSelected ? Color.blue.opacity(0.3)
//                                            : Color.gray.opacity(0.1))
//                                .clipShape(RoundedRectangle(cornerRadius: 12))
//                        }
//                        .disabled(isMatched)
//                    }
//                }
//            }
//            .padding(.horizontal)
//            
//            Spacer()
//            
//            if vm.isComplete {
//                VStack {
//                    Text("Completed!")
//                        .font(.title2)
//                    Text("Correct: \(vm.correct) / Attempts: \(vm.attempts)")
//                    Button("Retry") {
//                        vm.startRound(pairs: vm.pairs)
//                    }
//                    .padding(.top)
//                }
//            }
//        }
//    }
//}
//
//#Preview {
//    MatchItemQuiz(vm: MatchQuizViewModel.init(pairs: [
//        ImageToAnswerPair(imageName: "sun.max.fill", text: "Selamat Siang"),
//        ImageToAnswerPair(imageName: "cloud.sun.fill", text: "Selamat Pagi"),
//        ImageToAnswerPair(imageName: "sun.horizon.fill", text: "Selamat Sore"),
//        ImageToAnswerPair(imageName: "moon.fill", text: "Selamat Malam")
//    ]))
//}
