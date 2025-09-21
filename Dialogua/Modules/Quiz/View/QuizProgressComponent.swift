//
//  QuizProgressComponent.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//

import SwiftUI

struct QuizProgressComponent: View {
    @State private var progressFraction: CGFloat = 0.25
    @ObservedObject private var user = UserData.shared
    
    var body: some View {
        VStack(spacing: 6){
            Text("Keep going to unlock more lessons.")
                .font(.system(size: 13))
                .frame(maxWidth: .infinity, alignment: .leading)
            HStack(spacing: 8){
                HStack(spacing: 8){
                    Image("level-1")
                        .resizable()
                        .frame(width: 18, height: 18)
                    Text("A1")
                        .font(.system(size: 15, weight: .semibold))
                }
                .padding(0)
                .background(Color.white.opacity(0.5))
                .cornerRadius(20)
                
                VStack(spacing: 8){
                    GeometryReader{ geo in
                        ZStack(alignment: .leading){
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(red: 0.96, green: 0.96, blue: 0.96))
                                .frame(height: 9)
                            RoundedRectangle(cornerRadius: 20)
                                .fill(LinearGradient(
                                    stops: [
                                        Gradient.Stop(color: Color(red: 0.98, green: 0.65, blue: 0.13), location: 0.00),
                                        Gradient.Stop(color: Color(red: 1, green: 0.84, blue: 0.4), location: 1.00),
                                    ],
                                    startPoint: UnitPoint(x: 0.5, y: 0),
                                    endPoint: UnitPoint(x: 0.5, y: 1)
                                ))
                                .frame(width: geo.size.width * progressFraction, height: 9)
                        }.frame(maxWidth: .infinity)
                    }.frame( height: 9)
                }.frame(maxWidth: .infinity)
                
                Text("15%")
                    .fontWeight(.bold)
                    .font(.footnote)
            }
        }
        .padding(16)
        .background(Color.white)
        .frame(maxWidth: .infinity)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.03), radius: 6, x: -4, y: 3)
        .shadow(color: .black.opacity(0.03), radius: 11, x: -16, y: 14)
        .shadow(color: .black.opacity(0.02), radius: 14.5, x: -37, y: 31)
        .shadow(color: .black.opacity(0), radius: 17, x: -66, y: 56)
        .shadow(color: .black.opacity(0), radius: 19, x: -103, y: 87)
    }
}



#Preview {
    QuizProgressComponent()
}

