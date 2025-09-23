//
//  YouAreSet.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 23/09/25.
//

import SwiftUI
import Lottie
struct YouAreSet: View {
    var body: some View {
//        Text("You are set!")
        VStack(spacing: 32) {
            LottieView(animation: .named("Youre-all-set"))
                .resizable()
                .playbackMode(.playing(.toProgress(1, loopMode: .loop)))
                .scaledToFill()
                .frame(width: 192, height: 183)
            VStack(spacing: 16){
                Text("You’re all set!")
                    .font(.system(size: 34, weight: .bold))
                Text("One more step left to make Dialogua just right for you.")
                    .font(.system(size: 16))
                    .multilineTextAlignment(.center)
                    .foregroundColor(Color.grey300)
            }.frame(maxWidth: 312)
           
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.background)
    }
}

#Preview {
    YouAreSet()
}
