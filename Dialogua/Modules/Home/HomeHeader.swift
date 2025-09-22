//
//  HomeHeader.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//

import SwiftUI
import SwiftData
struct HomeHeader: View {
    @State private var progressFraction: CGFloat = 0.0
    @Environment(\.modelContext) private var modelContext
    @Query private var profiles: [UserProfile]
    @EnvironmentObject private var router: NavigationRouter
    @State private var userActivityService: UserActivityService? = nil
    
    var body: some View {
        VStack(spacing: 18){
            HStack{
                VStack{
                    Text("Hello")
                        .font(.subheadline)
                        .multilineTextAlignment(.leading)
                        .foregroundColor(Color(.black))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(profiles.first?.firstName ?? "")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(Color(.black))
                        .frame(maxWidth: .infinity, alignment: .leading)
                }.frame(maxWidth: .infinity)
                Spacer()
                HStack(spacing: 4){
                    Image("fire")
                    if let service = userActivityService {
                        Text("\(service.calculateStreak())")
                            .font(.title3)
                    } else {
                        Text("0")
                            .font(.title3)
                    }
                    Image(systemName: "chevron.right")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(.black))
                        .cornerRadius(20)
                }
                .padding(8)
                .background(.white.opacity(0.5))
                .cornerRadius(20)
            }
            .frame(maxWidth: .infinity)
            HStack(spacing: 8){
                Button {
                    router.navigate(to: .badge)
                } label: {
                    HStack(spacing: 8){
                        Image("level-1")
                            .resizable()
                            .frame(width: 18, height: 18)
                        Text("A1")
                            .font(.system(size: 15, weight: .semibold))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Color(.grey300))
                            .cornerRadius(20)
                    }.padding(8)
                        .background(Color.white.opacity(0.5))
                        .cornerRadius(20)
                }
                
                
                VStack(spacing: 8){
                    Text("You are now in Chapter 1, level \((profiles.first?.currentLevel ?? 0) + 1)")
                        .font(.system(size: 13))
                        .frame(maxWidth: .infinity, alignment: .leading)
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
                
            }
            
        }
        .padding(16)
        .background(Color(red: 0.91, green: 0.96, blue: 0.92))
        .frame(maxWidth: .infinity)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.03), radius: 6, x: -4, y: 3)
        .shadow(color: .black.opacity(0.03), radius: 11, x: -16, y: 14)
        .shadow(color: .black.opacity(0.02), radius: 14.5, x: -37, y: 31)
        .shadow(color: .black.opacity(0), radius: 17, x: -66, y: 56)
        .shadow(color: .black.opacity(0), radius: 19, x: -103, y: 87)
        .onAppear {
            if userActivityService == nil {
                userActivityService = UserActivityService(modelContext: modelContext)
            }
            if profiles.isEmpty {
                let profile = UserProfile()
                modelContext.insert(profile)
                try? modelContext.save()
            }
            let currentLevel = profiles.first?.currentLevel ?? 0
            progressFraction = CGFloat(currentLevel) / 10.0
        }
    }
}



#Preview {
    HomeHeader()
}
