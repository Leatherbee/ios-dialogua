//
//  HomeHeader.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//

import SwiftUI
struct HomeHeader: View {
    @State private var progressFraction: CGFloat = 0.25
    var body: some View {
        VStack(spacing: 18){
            HStack{
                VStack{
                    Text("Hello")
                        .font(.system(size: 15, weight: .semibold))
                        .multilineTextAlignment(.leading)
                        .foregroundColor(Color(.black))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text("Pramudita Harahap")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(Color(.black))
                        .frame(maxWidth: .infinity, alignment: .leading)
                }.frame(maxWidth: .infinity)
                Spacer()
                HStack(spacing: 4){
                    Image("fire")
                    Text("1")
                        .font(.system(size: 16, weight: .semibold))
                    Image(systemName: "chevron.right")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(.black))
                        .cornerRadius(20)
                }
                .padding(8)
                .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                .cornerRadius(20)
            }
            .frame(maxWidth: .infinity)
            HStack(spacing: 8){
                HStack(spacing: 8){
                    Image("level-1")
                        .resizable()
                        .frame(width: 18, height: 18)
                    Text("A1")
                        .font(.system(size: 15, weight: .semibold))
                    Image(systemName: "chevron.right")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(.greyThird))
                        .cornerRadius(20)
                }.padding(8)
                    .background(Color(red: 0.96, green: 0.96, blue: 0.96))
                    .cornerRadius(20)
                
                VStack(spacing: 8){
                    Text("You are now in Chapter 1, level 2")
                        .font(.system(size: 13))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    GeometryReader{ geo in
                        ZStack(alignment: .leading){
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(red: 0.96, green: 0.96, blue: 0.96))
                                .frame(height: 9)
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(red: 0.95, green: 0.78, blue: 0.44))
                                .frame(width: geo.size.width * progressFraction, height: 9)
                        }.frame(maxWidth: .infinity)
                    }.frame( height: 9)

                }.frame(maxWidth: .infinity)
                
            }
            
        }
        .padding(16)
        .background(Color(.white))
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
    HomeHeader()
}
