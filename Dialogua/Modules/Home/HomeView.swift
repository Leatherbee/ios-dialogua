//
//  HomeView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 10/09/25.
//
import SwiftUI
import SwiftData

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var router: NavigationRouter
    
    @Query private var profiles: [UserProfile]
    @EnvironmentObject var networkMonitor: NetworkMonitor
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    let columns1 = [
        GridItem(.flexible())
    ]
    var body: some View {
        ZStack {
            VStack(spacing: 16){
                if !networkMonitor.isConnected {
                    HStack(spacing: 10){
                        Image("offline")
                            .resizable()
                            .frame(width: 22, height: 20)
                        Text("You are offline")
                            .font(.system(size: 17))
                            .foregroundColor(Color.grey200)
                    }
                    .padding(.vertical, 4)
                    .frame(maxWidth: .infinity, alignment: .center)
                    
                }
                HomeHeader()
                ScrollView {
                    LazyVGrid(columns: columns, alignment: .leading, spacing: 16){
                        LazyVGrid(columns: columns1, spacing: 44) {
                            ForEach(viewModel.getOddLevels(), id: \.id) { level in
                                if level.levelNumber < (profiles.first?.currentLevel ?? 0) + 1{
                                    HomeCardLevel(level: level, status: .completed, actionButton: {viewModel.showSheets(level: level)})
                                } else if level.levelNumber == (profiles.first?.currentLevel ?? 0) + 1 {
                                    HomeCardLevel(level: level, status: .onProgress, actionButton: {viewModel.showSheets(level: level)})
                                }
                                else {
                                    HomeCardLevel(level: level, status: .locked, actionButton: {})
                                }
                               
                            }
                            
                        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                        LazyVGrid(columns: columns1, spacing: 82) {
                            ForEach(viewModel.getEvenLevels(), id: \.id) { level in
                                if level.levelNumber < (profiles.first?.currentLevel ?? 0) + 1 {
                                    HomeCardLevel(level: level, status: .completed, actionButton: {viewModel.showSheets(level: level)})
                                } else if level.levelNumber == (profiles.first?.currentLevel ?? 0) + 1 {
                                    HomeCardLevel(level: level, status: .onProgress, actionButton: {viewModel.showSheets(level: level)})
                                }
                                else {
                                    HomeCardLevel(level: level, status: .locked, actionButton: {})
                                }
                            }
                            
                        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                            .padding(.top, 44)
                    }
                    .task {
                        await viewModel.getLevels(context: modelContext)
                    }
                }.shadow(color: .black.opacity(0.03), radius: 6, x: -4, y: 3)
                    .shadow(color: .black.opacity(0.03), radius: 11, x: -16, y: 14)
                    .shadow(color: .black.opacity(0.02), radius: 14.5, x: -37, y: 31)
                    .shadow(color: .black.opacity(0), radius: 17, x: -66, y: 56)
                    .shadow(color: .black.opacity(0), radius: 19, x: -103, y: 87)
            }
            .padding()
            .background(Color(.background))
            
            if UserSession.shared.justLoggedIn == true {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        UserSession.shared.justLoggedIn = false
                    }
                
                VStack {
                    HomeAlert()
                }
                .padding()
                .frame(maxWidth: 287)
                .background(Color.white)
                .cornerRadius(16)
            }
        }
        .sheet(isPresented: $viewModel.showSheet) {
            HomeSheet(level: viewModel.selectedLevel!)
                .presentationDetents([.height(230)])
                .presentationDragIndicator(.visible)
                .environmentObject(router)
        }
        
    }
}


#Preview{
    HomeView()
}
