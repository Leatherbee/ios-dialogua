////
////  QuizView.swift
////  Spech
////
////  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
////
//
//import SwiftUI
//
//struct QuizView: View {
//    @StateObject private var navigationCoordinator = QuizNavigationCoordinator()
//    
//    var body: some View {
//        NavigationStack(path: $navigationCoordinator.path) {
//            LevelOnePartOneQuiz()
//                .environmentObject(navigationCoordinator)
//                .navigationDestination(for: QuizRoute.self) { route in
//                    switch route {
//                    case .partOne:
//                        LevelOnePartOneQuiz()
//                            .environmentObject(navigationCoordinator)
//                    case .partTwo:
//                        LevelOnePartTwoQuiz()
//                            .environmentObject(navigationCoordinator)
//                    case .partThree:
//                        LevelOnePartThreeQuiz()
//                            .environmentObject(navigationCoordinator)
//                    }
//                }
//        }
//    }
//}
//
//#Preview {
//    QuizView()
//}
