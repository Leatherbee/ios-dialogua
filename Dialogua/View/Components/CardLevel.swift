//
//  CardLevel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 10/09/25.
//

import SwiftUI

struct CardLevel: View {
    var body: some View {
        VStack {
            Rectangle()
            .foregroundColor(.clear)
            .frame(maxWidth: .infinity,  minHeight: 95, maxHeight: 95)
            .background(Color(red: 0.9, green: 0.87, blue: 1))
            .cornerRadius(14)
            HStack{
                VStack{
                    Text("Level 2")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.system(size: 17, weight: .semibold))
                    Text("Roleplay AI")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.system(size: 13))
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                }
                Spacer()
                VStack{
                    Image(systemName: "chevron.right")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(.white))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .padding(.vertical, 0)
                .background(Color(red: 0.68, green: 0.59, blue: 1))
                .cornerRadius(16)
            }
        }.padding(8)
            .background(Color(.white))
            .frame(maxWidth: .infinity)
            .cornerRadius(20)
    }
}

#Preview {
    CardLevel()
}
