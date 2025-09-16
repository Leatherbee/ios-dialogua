////
////  LevelView.swift
////  Dialogua
////
////  Created by Filza Rizki Ramadhan on 11/09/25.
////
//import SwiftUI
//
//struct LevelView: View {
//    let rows = [
//        GridItem(.flexible()),
//        GridItem(.flexible()),
//        GridItem(.flexible()),
//        GridItem(.flexible())
//        
//    ]
//    let columns = [
//        GridItem(.flexible()),
//        GridItem(.flexible()),
//        
//    ]
//    @StateObject var vm = MatchQuizViewModel(pairs: [
//        ImageToAnswerPair(imageName: "morning", text: "Selamat Pagi"),
//        ImageToAnswerPair(imageName: "full-sun", text: "Selamat Siang"),
//        ImageToAnswerPair(imageName: "half-sun", text: "Selamat Sore"),
//        ImageToAnswerPair(imageName: "moon", text: "Selamat Malam")
//    ])
//    @State private var showAlert = false
//    
//    var body: some View {
//        VStack{
//            VStack(alignment: .leading, spacing: 8){
//                Text("Question 1 of 4")
//                    .font(.system(size: 13))
//                    .frame(maxWidth: .infinity, alignment: .leading)
//                Text("Match the picture with the correct greeting")
//                    .font(.system(size: 28, weight: .bold))
//                    .frame(maxWidth: .infinity, alignment: .leading)
//            }
//            .padding()
//            .frame(maxWidth: .infinity)
//            LazyVGrid(columns: columns) {
//                LazyHGrid(rows: rows, spacing: 16) {
//                    ForEach(Array(vm.leftItems.keys), id: \.self) { id in
//                        let isMatched = vm.matchedLeft.contains(id)
//                        let isSelected = vm.selectedLeft == id
//                        Button{
//                            vm.selectLeft(id)
//                        } label:{
//                            Image(vm.leftItems[id]!)
//                                .frame(width: 57, height: 58)
//                                .foregroundStyle(
//                                    isMatched || isSelected
//                                    ? AnyShapeStyle(Color.white) // solid putih
//                                    : AnyShapeStyle(
//                                        LinearGradient(
//                                            colors: [Color("purpleThird"), Color("purplePrimary")],
//                                            startPoint: UnitPoint(x: 0.46, y: 0.5),
//                                            endPoint: UnitPoint(x: -0.02, y: 0.93)
//                                        )
//                                    )
//                                )
//                            
//                        }
//                        .padding(.horizontal, 58)
//                        .padding(.vertical, 26)
//                        .frame(height: 115)
//                        .frame(maxWidth: .infinity, alignment: .center)
//                        .background(LinearGradient(stops: [
//                            Gradient.Stop(color: Color(isMatched ? "GreenSecondary" : isSelected ? "purplePrimary" : "White"), location: 0.00),
//                            Gradient.Stop(color: Color(isMatched ? "GreenThird" : isSelected ? "purpleSecondary" : "White"), location: 1.00)
//                        ], startPoint: UnitPoint(x: 0.07, y: 0.97), endPoint: UnitPoint(x: 1.18, y: -0.22)))
//                        .cornerRadius(16)
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 16)
//                                .inset(by: 0.5)
//                                .stroke(Color(isMatched || isSelected ? .white : .gray), lineWidth: 1)
//                        )
//                        
//                    }
//                    
//                    
//                }
//                .frame(maxWidth: .infinity)
//                .padding()
//                LazyHGrid(rows: rows, spacing: 16) {
//                    ForEach(Array(vm.rightItems.keys), id: \.self) { id in
//                        let isMatched = vm.matchedRight.contains(id)
//                        let isSelected = vm.selectedRight == id
//                        Button{
//                            vm.selectRight(id)
//                        } label: {
//                            Text(vm.rightItems[id]!)
//                                .font(.system(size: 20, weight: .semibold))
//                                .kerning(0.38)
//                                .multilineTextAlignment(.center)
//                                .foregroundColor(isMatched || isSelected ? .white : .black)
//                        }
//                        .padding(.horizontal, 18)
//                        .padding(.vertical, 46)
//                        .frame(height: 115)
//                        .frame(maxWidth: .infinity, alignment: .center)
//                        .background(LinearGradient(stops: [
//                            Gradient.Stop(color: Color(isMatched ? "GreenSecondary" : isSelected ? "purplePrimary" : "White"), location: 0.00),
//                            Gradient.Stop(color: Color(isMatched ? "GreenThird" : isSelected ? "purpleSecondary" : "White"), location: 1.00)
//                        ], startPoint: UnitPoint(x: 0.07, y: 0.97), endPoint: UnitPoint(x: 1.18, y: -0.22)))
//                        .cornerRadius(16)
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 16)
//                                .inset(by: 0.5)
//                                .stroke(Color(isMatched || isSelected ? .white : .gray), lineWidth: 1)
//                        )
//                    }
//                    
//                }
//                .frame(maxWidth: .infinity)
//                .padding()
//            }
//
//        }
//        .onChange(of: vm.isComplete, { oldValue, newValue in
//            if newValue {
//                showAlert = true
//            }
//        }) 
//        .sheet(isPresented: $showAlert) {
//            AlertSuccess()
//                .presentationDetents([.height(174)]) 
//                       .presentationDragIndicator(.hidden)
//        }
//        
//    }
//    
//}
//
//#Preview {
//    LevelView()
//}
//
