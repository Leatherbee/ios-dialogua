//
//  Level2View.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 12/09/25.
//
import SwiftUI

struct Level2View: View {
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        
    ]
    var body: some View {
        VStack{
            VStack(alignment: .leading, spacing: 8){
                Text("Question 2 of 4")
                    .font(.system(size: 13))
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("Complete the sentence by choosing the correct word")
                    .font(.system(size: 20, weight: .semibold))
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.bottom, 16)
            .overlay(
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(Color("GreyThird")),
                alignment: .bottom
            )
            
            VStack {
                Text("Selamat datang di indonesia. Nama saya Yudha. Nama Kamu ___?")
                    .frame(maxWidth: .infinity, alignment: .leading)
                LazyVGrid(columns: columns){
                    Button{
                    } label: {
                        Text("Apa")
                            .font(.system(size: 20, weight: .semibold))
                            .kerning(0.38)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 46)
                    .frame(height: 115)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .background(LinearGradient(stops: [
                        Gradient.Stop(color: Color("White"), location: 0.00),
                        Gradient.Stop(color: Color( "White"), location: 1.00)
                    ], startPoint: UnitPoint(x: 0.07, y: 0.97), endPoint: UnitPoint(x: 1.18, y: -0.22)))
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .inset(by: 0.5)
                            .stroke(Color(.gray), lineWidth: 1)
                    )
                    Button{
                    } label: {
                        Text("Dimana")
                            .font(.system(size: 20, weight: .semibold))
                            .kerning(0.38)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 46)
                    .frame(height: 115)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .background(LinearGradient(stops: [
                        Gradient.Stop(color: Color("White"), location: 0.00),
                        Gradient.Stop(color: Color( "White"), location: 1.00)
                    ], startPoint: UnitPoint(x: 0.07, y: 0.97), endPoint: UnitPoint(x: 1.18, y: -0.22)))
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .inset(by: 0.5)
                            .stroke(Color(.gray), lineWidth: 1)
                    )
                    Button{
                    } label: {
                        Text("Siapa")
                            .font(.system(size: 20, weight: .semibold))
                            .kerning(0.38)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 46)
                    .frame(height: 115)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .background(LinearGradient(stops: [
                        Gradient.Stop(color: Color("White"), location: 0.00),
                        Gradient.Stop(color: Color( "White"), location: 1.00)
                    ], startPoint: UnitPoint(x: 0.07, y: 0.97), endPoint: UnitPoint(x: 1.18, y: -0.22)))
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .inset(by: 0.5)
                            .stroke(Color(.gray), lineWidth: 1)
                    )
                    Button{
                    } label: {
                        Text("Kemana")
                            .font(.system(size: 20, weight: .semibold))
                            .kerning(0.38)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 46)
                    .frame(height: 115)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .background(LinearGradient(stops: [
                        Gradient.Stop(color: Color("White"), location: 0.00),
                        Gradient.Stop(color: Color( "White"), location: 1.00)
                    ], startPoint: UnitPoint(x: 0.07, y: 0.97), endPoint: UnitPoint(x: 1.18, y: -0.22)))
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .inset(by: 0.5)
                            .stroke(Color(.gray), lineWidth: 1)
                    )
                }
            }
            .padding(.top, 16)
            .frame(maxWidth: .infinity)
            Spacer()
            Button {
                
            } label: {
                Text("Choose Answer")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Color("GreySecondary"))
            }
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(Color("Grey"))
            .cornerRadius(16)
        }
        .padding()
        
    }
    
}

#Preview {
    Level2View()
}
