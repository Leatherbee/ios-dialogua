//
//  BadgesView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import SwiftUI

struct BadgesView: View {
    @EnvironmentObject private var router: NavigationRouter
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        VStack{
            LazyVGrid(columns: columns) {
                VStack(spacing: 8){
                    Image("level-1")
                        .resizable()
                        .frame(width: 90, height: 90)
                    Button{
                        
                    }label: {
                        HStack{
                            Text("A1")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color.black)
                            Image(systemName: "chevron.right")
                                .font(.system(size: 16))
                                .foregroundColor(Color.grey300)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.secondary200)
                        .cornerRadius(16)
                    }
                }.padding(8)
                    .background(Color.white)
                    .cornerRadius(16)
                VStack(spacing: 8){
                    Image("level-locked")
                        .resizable()
                        .frame(width: 90, height: 90)
                    Button{
                        
                    }label: {
                        HStack{
                            Text("Locked")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color.grey200)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.secondary200)
                        .cornerRadius(16)
                    }
                    .disabled(true)
                }.padding(8)
                    .background(Color.white)
                    .cornerRadius(16)
                VStack(spacing: 8){
                    Image("level-locked")
                        .resizable()
                        .frame(width: 90, height: 90)
                    Button{
                        
                    }label: {
                        HStack{
                            Text("Locked")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color.grey200)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.secondary200)
                        .cornerRadius(16)
                    }
                    .disabled(true)
                }.padding(8)
                    .background(Color.white)
                    .cornerRadius(16)
                VStack(spacing: 8){
                    Image("level-locked")
                        .resizable()
                        .frame(width: 90, height: 90)
                    Button{
                        
                    }label: {
                        HStack{
                            Text("Locked")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color.grey200)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.secondary200)
                        .cornerRadius(16)
                    }
                    .disabled(true)
                }.padding(8)
                    .background(Color.white)
                    .cornerRadius(16)
                VStack(spacing: 8){
                    Image("level-locked")
                        .resizable()
                        .frame(width: 90, height: 90)
                    Button{
                        
                    }label: {
                        HStack{
                            Text("Locked")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color.grey200)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.secondary200)
                        .cornerRadius(16)
                    }
                    .disabled(true)
                }.padding(8)
                    .background(Color.white)
                    .cornerRadius(16)
                VStack(spacing: 8){
                    Image("level-locked")
                        .resizable()
                        .frame(width: 90, height: 90)
                    Button{
                        
                    }label: {
                        HStack{
                            Text("Locked")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color.grey200)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.secondary200)
                        .cornerRadius(16)
                    }
                    .disabled(true)
                }.padding(8)
                    .background(Color.white)
                    .cornerRadius(16)
                VStack(spacing: 8){
                    Image("level-locked")
                        .resizable()
                        .frame(width: 90, height: 90)
                    Button{
                        
                    }label: {
                        HStack{
                            Text("Locked")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color.grey200)
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.secondary200)
                        .cornerRadius(16)
                    }
                    .disabled(true)
                }.padding(8)
                    .background(Color.white)
                    .cornerRadius(16)
            }
            Spacer()
            Button{
                router.navigateBack()
            } label: {
                Text("Close")
                    .font(.body)
                    .fontWeight(.semibold)
                    .foregroundColor(Color.white)
                    .frame(maxWidth: .infinity)
            }
            .padding(.vertical, 18)
            .background(Color.primary500)
            .frame(maxWidth: .infinity)
            .cornerRadius(16)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.background)
        .navigationTitle("Badges")
    }
}

#Preview {
    BadgesView()
}
