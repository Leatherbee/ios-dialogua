//
//  ConnectingToAIView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//

import SwiftUI

struct ConnectingToAIView: View {
    @StateObject private var viewModel = TalkWithAIViewModel()
    @EnvironmentObject private var router: NavigationRouter
    
    var body: some View {
        VStack {
            HStack(alignment: .center, spacing: 12) {
                Image("talk-with-ai-connecting")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60, height: 60)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Tadpole")
                        .font(.largeTitle)
                        .foregroundColor(.white)

                    Text("connecting...")
                        .font(.title2)
                        .foregroundColor(.white.opacity(0.8))
                }
                
                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.top, 40)

            Spacer()

            Button(action: {
                viewModel.endCall()
                router.navigate(to: .callWithAIOnboarding)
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
            .padding(.bottom, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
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
        )
        .onAppear {
            viewModel.startConnection()
        }
        .onChange(of: viewModel.isConnected) { isConnected in
            if isConnected {
                router.navigate(to: .talkWithAI)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    ConnectingToAIView()
}



