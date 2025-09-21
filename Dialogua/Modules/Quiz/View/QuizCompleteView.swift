//
//  QuizCompleteView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
import SwiftUI

struct QuizCompleteView: View {
    @EnvironmentObject var router: NavigationRouter

    var body: some View {
        VStack {
            Spacer()
            
            VStack {
                Image("complete-medal")
                    .resizable()
                    .frame(width: 280, height: 258)
                
                Text("Amazing!")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding()
                
                Text("You’ve just completed this level. Great job!")
                    .font(.callout)
                    .fontWeight(.regular)
                    .multilineTextAlignment(.center)
                    .frame(width: 270)
            }
            
            Spacer()
            
            QuizProgressComponent()
            
            Spacer()
            
            Button{
                router.navigateToRoot()
            } label: {
                Text("Got It")
                    .foregroundColor(Color.white)
                    .font(.body)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
            }
            .padding(.vertical, 18)
            .frame(maxWidth: .infinity)
            .background(Color.primary500)
            .cornerRadius(16)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color.secondary500
        )
    }
}

#Preview {
    QuizCompleteView()
}

