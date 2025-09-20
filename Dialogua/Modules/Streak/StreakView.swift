//
//  StreakView.swift
//  Dialogua
//
//  Created by Filza Rizki Ramadhan on 20/09/25.
//

import SwiftUI

struct StreakView: View {
    var columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    var body: some View {
        VStack{
            Spacer()
            VStack(spacing: 32){
                VStack(spacing: 4){
                    ZStack{
                        Image("fire")
                            .resizable()
                            .frame(maxWidth: 105, maxHeight: 140)
                        Text("1")
                            .foregroundColor(Color.white)
                            .font(.system(size: 100, weight: .semibold))
                    }
                    Text("Day Streak this week!")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(Color.black)
                }
                VStack(spacing: 16){
                    LazyVGrid(columns: columns) {
                        VStack{
                            Text("Sun")
                                .font(.system(size: 17, weight: .semibold))
                                .multilineTextAlignment(.center)
                                .foregroundColor(Color(red: 0.98, green: 0.5, blue: 0.14))
                            Spacer()
                            Image("fire")
                                .resizable()
                                .frame(width: 31, height: 38)
                        }
                        VStack{
                            Text("Mon")
                                .font(.system(size: 17, weight: .semibold))
                                .multilineTextAlignment(.center)
                                .foregroundColor(Color.grey300)
                            Circle()
                                .frame(width: 35, height: 35)
                                .foregroundColor(Color.white)
                            
                        }
                        VStack{
                            Text("Tue")
                                .font(.system(size: 17, weight: .semibold))
                                .multilineTextAlignment(.center)
                                .foregroundColor(Color.grey300)
                            Circle()
                                .frame(width: 35, height: 35)
                                .foregroundColor(Color.white)
                            
                        }
                        VStack{
                            Text("Wed")
                                .font(.system(size: 17, weight: .semibold))
                                .multilineTextAlignment(.center)
                                .foregroundColor(Color.grey300)
                            Circle()
                                .frame(width: 35, height: 35)
                                .foregroundColor(Color.white)
                            
                        }
                        VStack{
                            Text("Thu")
                                .font(.system(size: 17, weight: .semibold))
                                .multilineTextAlignment(.center)
                                .foregroundColor(Color.grey300)
                            Circle()
                                .frame(width: 35, height: 35)
                                .foregroundColor(Color.white)
                        }
                        VStack{
                            Text("Fri")
                                .font(.system(size: 17, weight: .semibold))
                                .multilineTextAlignment(.center)
                                .foregroundColor(Color.grey300)
                            Circle()
                                .frame(width: 35, height: 35)
                                .foregroundColor(Color.white)
                        }
                        VStack{
                            Text("Sat")
                                .font(.system(size: 17, weight: .semibold))
                                .multilineTextAlignment(.center)
                                .foregroundColor(Color.grey300)
                            Circle()
                                .frame(width: 35, height: 35)
                                .foregroundColor(Color.white)
                        }
                    }
                    Rectangle()
                        .frame(maxWidth: .infinity, maxHeight: 1)
                        .foregroundColor(Color.grey200)
                    VStack(spacing: 8){
                        Text("Longest Streak: 1")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(Color.black)
                        Text("Consistency is the secret to success. Every day you return, you build momentum. Keep it going and make your streak unbreakable!")
                            .lineLimit(nil)
                            .multilineTextAlignment(.center)
                            .foregroundColor(Color.grey300)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }.padding()
                        .background(Color.white)
                        .cornerRadius(16)
                }.padding()
                Spacer()
                Button{
                    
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
        }.padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.secondary500)
            .navigationTitle("Streak")
    }
}

#Preview {
    StreakView()
}
