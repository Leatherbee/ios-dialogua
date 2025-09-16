//
//  HomeHeader.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 11/09/25.
//
import SwiftUI
struct HomeHeader: View {
    var showFullHeader: Bool = false

    var body: some View {
        VStack(spacing: showFullHeader ? 16 : 0) {
             
            VStack(spacing: 6) {
                HStack() {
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
                
                HStack(){
                    Text("You must complete challenges to advance to the next BIPA")
                        .font(.system(size: 12))
                        .foregroundColor(.white)
                        .frame(maxWidth: UIScreen.main.bounds.width * 0.5, alignment: .leading)
                    Spacer()
                }
                .frame(maxWidth: .infinity)
            }
            .opacity(showFullHeader ? 1 : 0)
            .frame(height: showFullHeader ? nil : 0)
            .animation(.easeInOut(duration: 0.25), value: showFullHeader)
             
            HStack(alignment: .top, spacing: 4) {
                HStack {
                    Image(systemName: "trophy.fill")
                        .resizable()
                        .frame(width: 16, height: 16)
                        .foregroundStyle(
                            LinearGradient(
                                gradient: Gradient(colors: [Color("OrangePrimary"),
                                                            Color("OrangeThird")]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    Text("Trophy: 0")
                        .foregroundColor(Color(.white))
                        .font(.system(size: 15, weight: .semibold))
                    Image(systemName: "chevron.right")
                        .resizable()
                        .frame(width: 4, height: 8)
                        .foregroundColor(Color(.white))
                }.padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.white.opacity(0.1))
                    .cornerRadius(20)
                
                Spacer()
                
                HStack {
                    Image("fire")
                        .resizable()
                        .frame(width: 12, height: 16)
                    Text("0")
                        .foregroundColor(Color(.white))
                        .font(.system(size: 15, weight: .semibold))
                    Image(systemName: "chevron.right")
                        .resizable()
                        .frame(width: 4, height: 8)
                        .foregroundColor(Color(.white))
                }.padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.white.opacity(0.1))
                    .cornerRadius(20)
                
                Spacer()
                
                HStack {
                    Image("lightning")
                        .resizable()
                        .frame(width: 12, height: 17)
                    Text("0")
                        .foregroundColor(Color(.white))
                        .font(.system(size: 15, weight: .semibold))
                    Image(systemName: "chevron.right")
                        .resizable()
                        .frame(width: 4, height: 8)
                        .foregroundColor(Color(.white))
                }.padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.white.opacity(0.1))
                    .cornerRadius(20)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, showFullHeader ? 32 : 16) 
        .background(
            LinearGradient(stops: [
                Gradient.Stop(color: Color("purplePrimary"), location: 0.08),
                Gradient.Stop(color: Color("purpleSecondary"), location: 1.00)
            ], startPoint: UnitPoint(x: 0.6, y: 1.16),
               endPoint: UnitPoint(x: 1.02, y: -0.25))
        )
        .cornerRadius(16)
        .animation(.easeInOut(duration: 0.25), value: showFullHeader)
    }
}



#Preview {
    HomeHeader()
}
