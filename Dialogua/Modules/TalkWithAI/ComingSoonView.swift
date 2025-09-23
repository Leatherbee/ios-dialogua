//
//  ComingSoonView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import SwiftUI

struct ComingSoonView: View {
    var body: some View {
        VStack {
            Spacer()
            VStack(spacing: 8){
                Image("onprogress-ai")
                    .resizable()
                    .frame(width: 160, height: 128)
                VStack(spacing: 4){
                    Text("Coming Soon")
                        .font(.largeTitle.bold())
                        .foregroundColor(Color.black)
                    Text("We’re working hard to bring this feature to you. Stay tuned!")
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .font(.callout)
                        .foregroundColor(Color.grey300)
                }
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 48)
            Spacer()
            Button{
                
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
        }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.background)
    }
}

#Preview {
    ComingSoonView()
}
