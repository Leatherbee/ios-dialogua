//
//  TalkWithAIView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//

import SwiftUI

struct TalkWithAIView: View {
    @StateObject private var viewModel = TalkWithAIViewModel()
    @EnvironmentObject private var router: NavigationRouter

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.primary400,
                    Color.primary500,
                    Color.primary500,
                    Color.primary500,
                    Color.primary600,
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack {
                Spacer()

                Text(viewModel.isAISpeaking ? "speaking..." : "listening...")
                    .font(.title2)
                    .padding()
                    .foregroundColor(.white.opacity(0.8))

                Image("talk-with-ai-icon-call")
                    .resizable()
                    .frame(width: 314, height: 240)
                    .scaleEffect(viewModel.isAISpeaking ? 1.1 : 1.0)
                    .animation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true),
                               value: viewModel.isAISpeaking)

                Spacer()

                if !viewModel.userText.isEmpty {
                    Text(viewModel.userText)
                        .font(.caption)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(12)
                        .padding(.horizontal, 24)
                }

                VStack(spacing: 20) {
                    Rectangle()
                        .fill(Color.clear)
                        .frame(height: 100)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            if viewModel.isRecording {
                                viewModel.stopRecording()
                            } else {
                                viewModel.startRecording()
                            }
                        }

                    Text(viewModel.isRecording ? "Tap to send" : "Tap to record")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.caption)

                    Button(action: {
                        viewModel.endCall()
                        router.navigate(to: .talkWithAIEnded)
                    }) {
                        VStack(spacing: 8) {
                            Image(systemName: "xmark")
                                .font(.system(size: 30, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 70, height: 70)
                                .background(Color.red)
                                .clipShape(Circle())

                            Text("end")
                                .foregroundColor(.white)
                                .font(.body)
                        }
                    }
                }
                .padding(.bottom, 40)
            }
        }
        .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
            Button("OK") {
                viewModel.errorMessage = nil
            }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
        .navigationBarBackButtonHidden(true)
    }
}


#Preview {
    TalkWithAIView()
}
