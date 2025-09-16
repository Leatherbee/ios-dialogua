////
////  TalkView.swift
////  Spech
////
////  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
////
//
//import SwiftUI
//import Combine
//
//enum SpeakingState {
//    case idle
//    case speaking
//}
//
//struct TalkView: View {
//    @State private var isCalling: Bool = true
//    @State private var speakingState: SpeakingState = .idle
//    @StateObject private var viewModel = ConversationViewModel()
//    
//    @State private var currentMessageIndex = 0
//    @State private var animateOpacity = false
//    private let processingMessages = [
//        "Hearing you...",
//        "Understanding your words...",
//        "Thinking of the best reply..."
//    ]
//    
//    // Timer for cycling messages
//    private let messageTimer = Timer.publish(every: 1.8, on: .main, in: .common).autoconnect()
//    
//    var body: some View {
//        VStack(spacing: 0) {
//            if isCalling {
//                Spacer()
//                Text("Yudha")
//                    .padding(.bottom, 60)
//                    .foregroundStyle(.white)
//                    .font(.system(size: 24, weight: .bold))
//    
//                ZStack(alignment: .bottom) {
//                    Image(speakingState == .idle ? "char-yudha" : "char-yudha-active")
//                        .resizable()
//                        .frame(width: 353, height: 579)
//                        .transition(.opacity.combined(with: .scale))
//                    
//                    // Animated Processing View
//                    if viewModel.isStreaming {
//                        VStack(spacing: 8) {
//                            HStack(spacing: 6) {
//                                ForEach(0..<3) { index in
//                                    Circle()
//                                        .fill(Color.white)
//                                        .frame(width: 10, height: 10)
//                                        .scaleEffect(animateOpacity ? 1.2 : 0.8)
//                                        .opacity(animateOpacity ? 1.0 : 0.4)
//                                        .animation(
//                                            .easeInOut(duration: 0.6)
//                                            .repeatForever()
//                                            .delay(Double(index) * 0.2),
//                                            value: animateOpacity
//                                        )
//                                }
//                            }
//                            
//                            Text(processingMessages[currentMessageIndex])
//                                .foregroundColor(.white)
//                                .font(.system(size: 16, weight: .medium))
//                                .opacity(animateOpacity ? 1.0 : 0.5)
//                                .animation(.easeInOut(duration: 0.5), value: animateOpacity)
//                        }
//                        .padding(.bottom, 0)
//                        .onAppear {
//                            animateOpacity = true
//                        }
//                        .onReceive(messageTimer) { _ in
//                            withAnimation(.easeInOut) {
//                                currentMessageIndex = (currentMessageIndex + 1) % processingMessages.count
//                            }
//                        }
//                    }
//                }
//                .frame(width: 353, height: 579)
//                .clipped()
//                ZStack {
//                    Rectangle()
//                        .fill(.purplePrimary)
//                        .frame(width: 500, height: 100)
//                    
//                    Button {
//                        print("DEBUG: End Call tapped")
//                        viewModel.stopEverything()
//                        isCalling = false
//                    } label: {
//                        Image(systemName: "phone.fill")
//                            .resizable()
//                            .frame(width: 32, height: 32)
//                            .foregroundStyle(.white)
//                            .padding(20)
//                            .background(Circle().fill(.red))
//                    }
//                }
//            } else {
//                CharacterProfileRounded()
//            }
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
//        .background(.purpleSecondary)
//        .ignoresSafeArea()
//        
//        // Start recording when view appears
//        .task {
//            do {
//                try viewModel.startRecording()
//            } catch {
//                print("ERROR: Failed to start recording: \(error)")
//                viewModel.errorMessage = error.localizedDescription
//            }
//        }
//        
//        .onChange(of: viewModel.isRecording) { _, _ in
//            updateSpeakingState()
//        }
//        .onChange(of: viewModel.isStreaming) { _, _ in
//            updateSpeakingState()
//        }
//    }
//    
//    private func updateSpeakingState() {
//        if viewModel.isRecording || viewModel.isStreaming {
//            speakingState = .speaking
//        } else {
//            speakingState = .idle
//        }
//    }
//}
//
//#Preview {
//    TalkView()
//}
