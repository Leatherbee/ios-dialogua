//
//  TalkWithAIView.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//

import SwiftUI

struct TalkWithAIView: View {
    var body: some View {
        VStack {
            
            Spacer()
            
            Image("talk-with-ai-icon-call")
                .resizable()
                .frame(width: 314, height: 240)

            Spacer()

            Button(action: {
                print("End call tapped")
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
            Color.primary500
        )
    }
}

#Preview {
    TalkWithAIView()
}
