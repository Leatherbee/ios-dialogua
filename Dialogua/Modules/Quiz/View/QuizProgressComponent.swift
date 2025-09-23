//
//  QuizProgressComponent.swift
//  Dialogua
//
//  Created by Pramuditha Muhammad Ikhwan on 21/09/25.
//

import SwiftUI
import SwiftData

struct QuizProgressComponent: View {
    var levelNumber: Int
    var currentLevel: Int
    
    @State private var progressFraction: CGFloat = 0.0
    @State private var animatedPercentage: Int = 0
    
    var body: some View {
        VStack(spacing: 6) {
            Text("Keep going to unlock more lessons.")
                .font(.system(size: 13))
                .frame(maxWidth: .infinity, alignment: .leading)
            
            HStack(spacing: 8) {
                HStack(spacing: 8) {
                    Image("level-1")
                        .resizable()
                        .frame(width: 18, height: 18)
                    Text("A\(levelNumber)")
                        .font(.system(size: 15, weight: .semibold))
                }
                .padding(6)
                .background(Color.white.opacity(0.5))
                .cornerRadius(20)
                
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color(red: 0.96, green: 0.96, blue: 0.96))
                            .frame(height: 9)
                        
                        RoundedRectangle(cornerRadius: 20)
                            .fill(LinearGradient(
                                stops: [
                                    Gradient.Stop(color: Color(red: 0.98, green: 0.65, blue: 0.13), location: 0),
                                    Gradient.Stop(color: Color(red: 1, green: 0.84, blue: 0.4), location: 1)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            ))
                            .frame(width: geo.size.width * progressFraction, height: 9)
                    }
                }
                .frame(height: 9)
                
                Text("\(animatedPercentage)%")
                    .fontWeight(.bold)
                    .font(.footnote)
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(16)
        .onAppear {
            progressFraction = 0
            animatedPercentage = 0
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.8)) {
                    if currentLevel < levelNumber {
                        progressFraction = CGFloat(currentLevel) / CGFloat(max(levelNumber, 1))
                    } else {
                        progressFraction = 1.0
                    }
                    
                    animatedPercentage = Int(progressFraction * 100)
                }
            }
        }
    }
}
