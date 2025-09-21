//
//  HomeView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 10/09/25.
//
import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @Environment(\.modelContext) private var modelContext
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
                HomeHeader()
                ScrollView {
                    LazyVGrid(columns: columns, alignment: .leading, spacing: 16){
                        LazyVGrid(columns: columns1, spacing: 44) {
                            
                            ForEach(viewModel.getOddLevels(), id: \.id) { level in
                                HomeCardLevel(level: level, status: .completed, actionButton: {viewModel.showSheets(level: level)})
                                ForEach(level.quizzes, id: \.id) { quizz in
                                    Text("\(quizz.question)")
                                    ForEach(quizz.options, id: \.id) {option in
                                        Text("\(option.optionText)")
                                        
                                    }
                                    
                                }
                            }
                            
                        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                        LazyVGrid(columns: columns1, spacing: 82) {
                            ForEach(viewModel.getEvenLevels(), id: \.id) { level in
                                HomeCardLevel(level: level, status: .completed, actionButton: {viewModel.showSheets(level: level)})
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
                .presentationDetents([.height(200)])
                .presentationDragIndicator(.visible)
        }
        
    }
}


#Preview{
    HomeView()
}
