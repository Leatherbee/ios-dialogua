//
//  ProfileView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 19/09/25.
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @StateObject private var vm = ProfileViewModel()
    @EnvironmentObject private var router: NavigationRouter
    @Query private var profiles: [UserProfile]
    @State private var fullName = ""
    @Environment(\.modelContext) private var modelContext
    @State private var progressFraction: CGFloat = 0.0
    @EnvironmentObject private var AuthManager: AuthManager
    @State private var userActivityService: UserActivityService? = nil
    var body: some View {
        ScrollView{
            VStack(spacing: 16){
                ZStack {
                    Circle()
                        .frame(maxWidth: 73, maxHeight: 73)
                        .foregroundColor(Color.primary500)
                    if let firstName = profiles.first?.firstName, let firstChar = firstName.first {
                        Text(String(firstChar))
                            .font(.system(size: 38, weight: .bold))
                            .frame(width: 73)
                            .foregroundColor(Color.white)
                    }
                    
                }
                Text(String("\(profiles.first?.firstName ?? "") \(profiles.first?.lastName ?? "")"))
                    .multilineTextAlignment(.center)
                    .font(.title2)
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity, alignment: .center)
                VStack(spacing: 16) {
                    VStack{
                        Text("You’re now at A2 Level. Soon, you’ll be able to talk about everyday topics, share feelings, and describe routines.")
                        
                            .multilineTextAlignment(.leading)
                            .font(.caption)
                            .fontWeight(.regular)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.bottom, 16)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(Color.grey300),
                        alignment: .bottom
                    )
                    HStack(spacing: 8) {
                        HStack(spacing: 8){
                            Image("level-1")
                                .resizable()
                                .frame(width: 20, height: 20)
                            Text("A1")
                                .font(.subheadline.bold())
                                .foregroundColor(Color.black)
                        }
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
                        Text("\((profiles.first?.currentLevel ?? 0) * 10)%")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .foregroundColor(Color.primary500)
                    }
                }
                .padding()
                .background(Color(red: 0.91, green: 0.96, blue: 0.92))
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.03), radius: 6, x: -4, y: 3)
                .shadow(color: .black.opacity(0.03), radius: 11, x: -16, y: 14)
                .shadow(color: .black.opacity(0.02), radius: 14.5, x: -37, y: 31)
                .shadow(color: .black.opacity(0), radius: 17, x: -66, y: 56)
                .shadow(color: .black.opacity(0), radius: 19, x: -103, y: 87)
                VStack (spacing: 16){
                    HStack {
                        Text("Badge")
                            .font(.body)
                            .fontWeight(.semibold)
                        Spacer()
                        Button{
                            router.navigate(to: .badge)
                        }
                        label:{
                            HStack {
                                Text("View All")
                                    .font(.system(size: 13))
                                    .foregroundColor(Color.grey300)
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 13))
                                    .foregroundColor(Color.grey300)
                            }
                        }
                    }
                    HStack {
                        VStack {
                            Image("level-1")
                                .resizable()
                                .frame(width: 75, height: 75)
                            Text("A1")
                                .font(.caption)
                                .fontWeight(.semibold)
                        }
                        Spacer()
                        VStack {
                            Image("level-locked")
                                .resizable()
                                .frame(width: 75, height: 75)
                            Text("A2")
                                .font(.caption)
                                .fontWeight(.semibold)
                        }
                        Spacer()
                        VStack {
                            Image("level-locked")
                                .resizable()
                                .frame(width: 75, height: 75)
                            Text("Locked")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(Color.grey300)
                        }
                        Spacer()
                        VStack {
                            Image("level-locked")
                                .resizable()
                                .frame(width: 75, height: 75)
                            Text("Locked")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(Color.grey300)
                        }
                    }
                    
                    Rectangle()
                        .frame(maxWidth: .infinity, maxHeight: 1)
                        .foregroundColor(Color.grey300)
                    
                    HStack {
                        HStack(spacing: 10){
                            Image("fire")
                                .resizable()
                                .frame(width: 26, height: 28)
                            HStack{
                                if let service = userActivityService {
                                    Text("\(service.calculateStreak()) ")
                                        .font(.system(size: 17, weight: .bold))
                                } else {
                                    Text("0 ")
                                        .font(.system(size: 17, weight: .bold))
                                }
                                Text("Streak days")
                                    .font(.system(size: 17, weight: .regular))
                            }
                        }
                        Spacer()
                        NavigationLink(value: Route.streak) {
                            Text("Detail")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color.grey300)
                            Image(systemName: "chevron.right")
                                .font(.system(size: 17, weight: .regular))
                                .foregroundColor(Color.grey300)
                        }
                    }
                }.padding()
                    .background(Color.white)
                    .cornerRadius(16)
                VStack(spacing: 16){
                    HStack {
                        Text("Account")
                            .font(.system(size: 13))
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 18))
                    }
                    HStack {
                        Text("Setting")
                            .font(.system(size: 13))
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 18))
                    }
                    HStack {
                        Text("Support")
                            .font(.system(size: 13))
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 18))
                    }
                    HStack {
                        Text("About")
                            .font(.system(size: 13))
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 18))
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.white)
                .cornerRadius(16)
                Button(action: {
                    Task {
                        await vm.logoutAttempt(authManager: AuthManager, context: modelContext)
                        router.clearNavigate()
                    }
                }) {
                    Text("Logout")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(Color.black)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.white)
                .cornerRadius(16)
            }.padding(16)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.background)
        }
        .background(Color.background)
        .onAppear{
            let currentLevel = profiles.first?.currentLevel ?? 0
            progressFraction = CGFloat(currentLevel) / 10.0
            if userActivityService == nil {
                userActivityService = UserActivityService(modelContext: modelContext)
            }
        }
        
    }
}

#Preview {
    ProfileView()
}
