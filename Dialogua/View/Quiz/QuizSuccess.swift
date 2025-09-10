//
//  QuizSuccess.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import SwiftUI

struct QuizSuccess: View {
    var body: some View {
        VStack {
            Image(systemName: "checkmark.seal")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundColor(.green)
                .padding()
            
            Text("Congratulations you finish the quiz!")
                .font(.headline)
                .padding()
        }
    }
}

#Preview {
    QuizSuccess()
}
