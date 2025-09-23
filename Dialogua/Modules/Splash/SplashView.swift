//
//  Loading.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 19/09/25.
//

import SwiftUI
import Lottie

struct SplashView: View {
    var body: some View {
        VStack(spacing: 10){
            LottieAnimationUIView(animationName: "splash-screen", width: 255, height: 2000)
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        .background(Color.primary500)

    }
}

#Preview {
    SplashView()
}
