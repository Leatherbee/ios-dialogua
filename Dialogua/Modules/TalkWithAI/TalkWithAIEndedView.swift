//
//  TalkWithAIEndedView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//

import SwiftUI

struct TalkWithAIEndedView: View {
    @EnvironmentObject private var router: NavigationRouter
    
    var body: some View {
        VStack {
            VStack {
                Spacer()
                
                Image("talk-with-ai-icon-ended")
                    .resizable()
                    .frame(width: 249, height: 249)
                
                Text("Way to go!")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .padding()
                
                Text("Every call helps you grow more confident. Ready for the next one?")
                    .font(.callout)
                    .fontWeight(.regular)
                    .multilineTextAlignment(.center)
                    .frame(width: 270)
                
                Spacer()
            }
            

            Button{
                router.navigateToRoot()
            } label: {
                Text("Back to Home")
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
            Color.background
        )
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    TalkWithAIEndedView()
}
