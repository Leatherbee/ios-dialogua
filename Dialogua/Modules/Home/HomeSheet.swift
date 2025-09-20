//
//  HomeSheet.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 19/09/25.
//

import SwiftUI

struct HomeSheet: View {
    var body: some View {
        VStack(spacing: 32) {
            ZStack {
                Text("Level 1")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color.grey300)
                    .frame(maxWidth: .infinity, alignment: .center)
                Text("Cancel")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color.grey300)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
            Text("Recognize and choose greetings that are appropriate to the time context.")
                .font(.body)
                .fontWeight(.regular)
                .frame(maxWidth: .infinity, alignment: .leading)
            Button {
                
            } label: {
                Text("Start Exercise")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color.white)
            }
            .padding(.vertical, 18)
            .frame(maxWidth: .infinity)
            .background(Color.primary500)
            .cornerRadius(16)
        }.padding()
    }
}

#Preview {
    HomeSheet()
}
