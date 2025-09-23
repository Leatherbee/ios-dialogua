//
//  QuizCompleteView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
import SwiftUI
import SwiftData
import Lottie
struct QuizCompleteView: View {
    @EnvironmentObject var router: NavigationRouter
    @State private var userActivityService: UserActivityService? = nil
    @Query private var profiles: [UserProfile]
    @State var levelNumber: Int
    @Environment(\.modelContext) private var modelContext
 
    @State private var animatedLevel: Int = 0
    
    var body: some View {
        VStack {
            Spacer()
            
            VStack {
//                LottieAnimationUIView(name: "medal-animated")
//                    .frame(width: 280, height: 258)
//                    .onAppear {
//                        self.animatedLevel = levelNumber
//                    }
                LottieView(animation: .named("medal-page"))
                    .resizable()
                    .playbackMode(.playing(.toProgress(1, loopMode: .loop)))
                    .scaledToFill()
                    .frame(width: 280, height: 258)
                Text("Amazing!")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding()
                
                Text("You’ve just completed this level. Great job!")
                    .font(.callout)
                    .multilineTextAlignment(.center)
                    .frame(width: 270)
            }
            
            Spacer()
            
            QuizProgressComponent(levelNumber: levelNumber, currentLevel: max(profiles.first?.currentLevel ?? 0, levelNumber))

            
            Spacer()
            
            Button {
                guard let profile = profiles.first else { return }
                
                if profile.currentLevel < levelNumber {
                    profile.currentLevel = levelNumber
                    do {
                        try profile.modelContext?.save()
                    } catch {
                        print("❌ Failed to save profile: \(error)")
                    }
                }
                router.navigateToRoot()
            } label: {
                Text("Got It")
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
            }
            .padding(.vertical, 18)
            .background(Color.primary500)
            .cornerRadius(16)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.secondary500)
        .onAppear{
            if userActivityService == nil {
                userActivityService = UserActivityService(modelContext: modelContext)
            }
        }
    }
}

#Preview {
//    QuizCompleteView(levelNumber: 0)
}

