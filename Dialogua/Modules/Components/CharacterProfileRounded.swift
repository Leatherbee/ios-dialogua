//
//  CharacterProfileRounded.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 14/09/25.
//

import SwiftUI

struct CharacterProfileRounded: View {
    var body: some View {
        VStack {
            Image("char-profile")
                .resizable()
                .frame(width: 186, height: 186)
                .padding()
            Text("Yudha")
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(.white)
                .padding(.bottom, 4)
            Text("Local Buddy Guide")
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    CharacterProfileRounded()
}
