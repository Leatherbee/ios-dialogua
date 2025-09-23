//
//  HomeAlert.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 19/09/25.
//

import SwiftUI
import Lottie
struct HomeAlert: View {
    var body: some View {
        VStack {
            LottieView(animation: .named("welcoming-card"))
                .resizable()
                .playbackMode(.playing(.toProgress(1, loopMode: .loop)))
                .scaledToFill()
                .frame(width: 255, height: 146)
            VStack {
                Text("Welcome to Dialogua")
                    .font(.body)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .foregroundColor(Color.black)
                Text("You are starting at Level A1. Begin your journey by answering quizzes. The more you complete, the higher your level will be! 🚀")
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .font(.caption)
                    .fontWeight(.regular)
                    .foregroundColor(Color.grey300)
                    
                Button {
                    UserSession.shared.justLoggedIn = false
                } label: {
                    Text("Got it")
                        .multilineTextAlignment(.center)
                        .font(.body)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.primary500)
                .cornerRadius(16)
            }
        }
    }
}

#Preview {
    HomeAlert()
}
