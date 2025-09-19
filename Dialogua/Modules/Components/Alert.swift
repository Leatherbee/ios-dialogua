//
//  Aler.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 11/09/25.
//

import SwiftUI

struct AlertSucces: View {
    var body: some View {
        VStack{
            HStack{
                Image("Success")
                Text("You're Great!")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.correct600))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Button{} label: {
                Text("Next")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(
                Color(.correct400)
            )
            .cornerRadius(16)
        }
        .padding()
        .frame(height: 174, alignment: .leading)
        .background(
            Color(.correct600)
        )
    }
}

struct AlertFailed: View {
    var body: some View {
        VStack{
            HStack{
                Image(systemName: "xmark")
                    .resizable()
                    .frame(width: 17, height: 17)
                    .foregroundColor(Color(.wrong400))
                Text("Wrong answer!")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.wrong300))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Button{} label: {
                Text("Try Again")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.white))
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(
                Color(.wrong300)
            )
            .cornerRadius(16)
        }
        .padding()
        .frame(height: 174, alignment: .leading)
        .background(
            Color(.wrong400)
        )
    }
}

#Preview {
    AlertFailed()
}
