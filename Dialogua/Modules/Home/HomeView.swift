//
//  HomeView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 10/09/25.
//
import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    let columns1 = [
        GridItem(.flexible())
    ]
    var body: some View {
        VStack(spacing: 16){
            HomeHeader()
            ScrollView {
                LazyVGrid(columns: columns, alignment: .leading, spacing: 16){
                    LazyVGrid(columns: columns1, spacing: 82) {
                        ForEach(viewModel.getOddLevels(), id: \.id) { level in
                            HomeCardLevel(level: GetLevelsResponse(id: level.id, level: level.level, type: level.type, banner: level.banner))
                        }
                        
                    }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    LazyVGrid(columns: columns1, spacing: 82) {
                        ForEach(viewModel.getEvenLevels(), id: \.id) { level in
                            HomeCardLevel(level: GetLevelsResponse(id: level.id, level: level.level, type: level.type, banner: level.banner))
                        }
                        
                    }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .padding(.top, 84)
                }
                .task {
                    await viewModel.getLevels()
                }
            }.shadow(color: .black.opacity(0.03), radius: 6, x: -4, y: 3)
                .shadow(color: .black.opacity(0.03), radius: 11, x: -16, y: 14)
                .shadow(color: .black.opacity(0.02), radius: 14.5, x: -37, y: 31)
                .shadow(color: .black.opacity(0), radius: 17, x: -66, y: 56)
                .shadow(color: .black.opacity(0), radius: 19, x: -103, y: 87)
        }.padding()
        
    }
}


#Preview{
    HomeView()
}
