////
////  TalkView.swift
////  Spech
////
////  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
////
//
//import SwiftUI
//
//struct TalkView: View {
//    @StateObject var vm = ConvoViewModel()
//
//    var body: some View {
//        ScrollView {
//            VStack {
//                VStack(alignment: .leading) {
//                    Text("You: \(vm.lastUserText)").frame(maxWidth: .infinity, alignment: .topLeading)
//                        .padding()
//                }
//                .frame(width: 360, height: 200)
//                .background(Color.white.opacity(0.2))
//                .cornerRadius(10)
//                .overlay(
//                    RoundedRectangle(cornerRadius: 10)
//                        .stroke(.gray.opacity(0.3), lineWidth: 1)
//                )
//                .padding()
//                
//                VStack(alignment: .leading) {
//                    Text("AI: \(vm.lastAIText)").frame(maxWidth: .infinity, alignment: .topLeading)
//                        .padding()
//                }
//                .frame(maxWidth: 360, maxHeight: .infinity)
//                .background(Color.white.opacity(0.2))
//                .cornerRadius(10)
//                .overlay(
//                    RoundedRectangle(cornerRadius: 10)
//                        .stroke(.gray.opacity(0.3), lineWidth: 1)
//                )
//                .padding()
//                
//                HStack {
//                    Button {
//                        vm.forceStopListening()
//                    } label: {
//                        Text("Stop Listening")
//                    }
//                    .frame(width: 160, height: 44)
//                    .background(.pink)
//                    .foregroundStyle(.white)
//                    .cornerRadius(10)
//
//                    Button {
//                        vm.isListening ? vm.stopListening() : vm.startListening()
//                    } label: {
//                        vm.isListening ? Text("Stop") : Text("Speak")
//                    }
//                    .frame(width: 160, height: 44)
//                    .background(.greenPrimary)
//                    .foregroundStyle(.white)
//                    .cornerRadius(10)
//                }
//
//            }
//            .padding()
//            .onAppear { vm.asr.requestPermissions() }
//        }
//    }
//}
//
//#Preview {
//    TalkView(vm: ConvoViewModel.init())
//}
