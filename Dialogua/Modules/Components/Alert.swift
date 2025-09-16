//
//  Aler.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 11/09/25.
//

import SwiftUI

struct AlertSuccess: View {
    var onNext: () -> Void
    
    var body: some View {
        VStack{
            HStack{
                Image("Success")
                Text("You're Great!")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.greenBold))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Button{
                onNext()
            } label: {
                Text("Next")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(
                Color(.greenSecondary)
            )
            .cornerRadius(16)
        }
        .padding()
        .frame(height: 174, alignment: .leading)
        .background(
            Color(.greenThird)
        )
    }
}

struct AlertFailed: View {
    var onRetry: () -> Void
    
    var body: some View {
        VStack{
            HStack{
                Image(systemName: "xmark")
                    .resizable()
                    .frame(width: 17, height: 17)
                    .foregroundColor(Color(.textWrong))
                Text("Wrong answer!")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.textWrong))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            Button{
                onRetry()
            } label: {
                Text("Try Again")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color(.white))
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(
                Color(.buttonWrong)
            )
            .cornerRadius(16)
        }
        .padding()
        .frame(height: 174, alignment: .leading)
        .background(
            Color(.redWrong)
        )
    }
}

#Preview {
    AlertFailed(onRetry: {})
}
