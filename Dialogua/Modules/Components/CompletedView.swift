//
//  CompletedView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 15/09/25.
//

import SwiftUI

struct CompletedView: View {
    var body: some View {
        ZStack{
            Color(.purpleFourth).ignoresSafeArea()
            VStack{
                Image("accent-bg")
                    .resizable()
                    .frame(width: 321, height: 128)
                Spacer()
            }
            
            VStack(spacing: 45){
                Image("emoji-smile")
                    .resizable()
                    .frame(width: 80, height: 80)
                VStack{
                    Text("Amazing!")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)
                    Text("You’ve just completed this level. Great job!")
                        .font(.system(size: 16, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .frame(width: 270, alignment: .center)
                }
                VStack{
                    Text("Keep going to unlock more lessons.")
                        .font(.system(size: 17))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                }
                .padding(.top, 32)
                .overlay(
                    Rectangle()
                        .frame(height: 1)
                        .foregroundColor(Color("GreyThird")),
                    alignment: .top
                )
                Spacer()
                Button {
                    
                } label: {
                    Text("Got It")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(.purpleFourth))
                }
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color(.white))
                .cornerRadius(16)
                
                
            }
            .padding(.top, 128)
            .padding()
        }
    }
}

#Preview {
    CompletedView()
}
