//
//  HomeSheet.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 19/09/25.
//

import SwiftUI

struct HomeSheet: View {
    @State var level: Level
    var body: some View {
        VStack(spacing: 32) {
            ZStack {
                Text("Level \(level.levelNumber)")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color.grey300)
                    .frame(maxWidth: .infinity, alignment: .center)
                Text("Cancel")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color.grey300)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
            Text("\(level.levelDescription)")
                .font(.body)
                .fontWeight(.regular)
                .frame(maxWidth: .infinity, alignment: .leading)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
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
    //    HomeSheet()
}
