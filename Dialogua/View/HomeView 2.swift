//
//  HomeView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 10/09/25.
//
import SwiftUI

struct HomeView: View {
    var body: some View {
        ScrollView{
            VStack {
                HStack(){
                    Text("Hi, Pramudita Harahap")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                    Spacer()
                    HStack(alignment: .center, spacing: 4) {
                        Image("tier")
                            .resizable()
                            .frame(width: 20, height: 20)
                        Text("BIPA 1")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(Color(.white))
                        Image(systemName: "chevron.right")
                            .frame(width: 16, height: 16)
                            .foregroundColor(Color(.white))
                        
                    }
                    .padding(8)
                    .background(.white.opacity(0.1))
                    .cornerRadius(20)
                }
                HStack{
                    Text("You must complete challenges to advance to the next BIPA")
                        .font(.system(size: 12))
                        .foregroundColor(.white)
                        .frame(maxWidth: UIScreen.main.bounds.width * 0.5)
                    Spacer()
                }
                .frame(maxWidth: .infinity)
                
            }.padding(.horizontal, 12)
                .padding(.vertical, 32)
                .background(LinearGradient(stops: [
                    Gradient.Stop(color: Color("purplePrimary"), location: 0.08),
                    Gradient.Stop(color: Color("purpleSecondary"), location: 1.00)
                ], startPoint: UnitPoint(x: 0.6, y: 1.16), endPoint: UnitPoint(x: 1.02, y: -0.25)))
                .cornerRadius(16)
            ZStack(alignment: .top) {
                VStack(){
                    Image("road")
                        .resizable()
                        .frame(minWidth: 361, minHeight: 658)
                    
                }.padding(.top, 32)
                VStack(spacing:124) {
                    HStack {
                        CardLevel(progress: "Done", level: 1)
                        Spacer()
                        CardLevel(progress: "Done", level: 1)
                    }
                    .padding(.horizontal, 58)
                    HStack {
                        CardLevel(progress: "Progress", level: 1)
                    }
                    .padding(.horizontal, 58)
                    HStack {
                        CardLevel(progress: "Locked", level: 1)
                        Spacer()
                        CardLevel(progress: "Locked", level: 1)
                    }
                    .padding(.horizontal, 58)
                    HStack {
                        CardLevel(progress: "Locked", level: 1)
                    }
                }
            }
        }
        .padding()
    }
}


#Preview{
    HomeView()
}
