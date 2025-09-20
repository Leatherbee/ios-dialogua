//
//  Loading.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 19/09/25.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        VStack{
            Image("splash-asset")
                .frame(maxWidth: 220, maxHeight: 180)
                Text("")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.primary500)

    }
}

#Preview {
    SplashView()
}
