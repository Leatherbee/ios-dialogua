//
//  HomeCardLevel.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 16/09/25.
//

import SwiftUI

struct HomeCardLevel: View {
    @State var level: GetLevelsResponse
    var body: some View {
        VStack {
            AsyncImage(url: ImageFetch.bannerURL(from: level.banner)) { phase in
                switch phase {
                case .empty:
                    ProgressView().frame(height: 150)
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity,  minHeight: 95, maxHeight: 95)                        .cornerRadius(14)
                case .failure:
                    Rectangle()
                        .foregroundColor(.clear)
                        .frame(maxWidth: .infinity,  minHeight: 95, maxHeight: 95)
                        .background(Color(red: 0.9, green: 0.87, blue: 1))
                        .cornerRadius(14)
                @unknown default:
                    Rectangle()
                        .foregroundColor(.clear)
                        .frame(maxWidth: .infinity,  minHeight: 95, maxHeight: 95)
                        .background(Color(red: 0.9, green: 0.87, blue: 1))
                        .cornerRadius(14)
                }
            }
            HStack{
                VStack{
                    Text("Level \(level.level)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.system(size: 17, weight: .semibold))
                    Text("\(level.type)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.system(size: 13))
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                }
                Spacer()
                VStack{
                    Image(systemName: "chevron.right")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(.white))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .padding(.vertical, 0)
                .background(Color(red: 0.68, green: 0.59, blue: 1))
                .cornerRadius(16)
            }
        }.padding(8)
            .background(Color(.white))
            .frame(maxWidth: .infinity)
            .cornerRadius(20)
    }
}

#Preview {
    HomeCardLevel(level: GetLevelsResponse(id: "dsf", level: 1, type: "Match", banner: "a"))
}
