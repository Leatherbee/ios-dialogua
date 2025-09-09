//
//  MatchItem.swift
//  Spech
//
//  Created by Pramuditha Muhammad Ikhwan on 09/09/25.
//

import SwiftUI

struct MatchItem: View {
    @State var isImageSelected: Bool = false
    @State var isAnswerSelected: Bool = false
    
    var body: some View {
        VStack(alignment: .center) {
            Text("Match the picture with the correct greeting")
            
            VStack(alignment: .leading) {
                HStack {
                    Button {
                        isImageSelected.toggle()
                    } label: {
                        Image(systemName: "moon.fill")
                            .foregroundStyle(isImageSelected ? .blue : .gray)
                    }
                    .padding()
                    
                    Button {
                        isAnswerSelected.toggle()
                    } label: {
                        Text("Selamat pagi")
                            .foregroundStyle(isAnswerSelected ? .blue : .gray)
                    }
                    .padding()
                }
                
                HStack {
                    Button {
                        isImageSelected.toggle()
                    } label: {
                        Image(systemName: "sun.max.fill")
                            .foregroundStyle(isImageSelected ? .blue : .gray)
                    }
                    .padding()
                    
                    Button {
                        isAnswerSelected.toggle()
                    } label: {
                        Text("Selamat Siang")
                            .foregroundStyle(isAnswerSelected ? .blue : .gray)
                    }
                    .padding()
                }
                
                HStack {
                    Button {
                        isImageSelected.toggle()
                    } label: {
                        Image(systemName: "sun.horizon.fill")
                            .foregroundStyle(isImageSelected ? .blue : .gray)
                    }
                    .padding()
                    
                    Button {
                        isAnswerSelected.toggle()
                    } label: {
                        Text("Selamat Malam")
                            .foregroundStyle(isAnswerSelected ? .blue : .gray)
                    }
                    .padding()
                }
                
                HStack {
                    Button {
                        isImageSelected.toggle()
                    } label: {
                        Image(systemName: "cloud.sun.fill")
                            .foregroundStyle(isImageSelected ? .blue : .gray)
                    }
                    .padding()
                    
                    Button {
                        isAnswerSelected.toggle()
                    } label: {
                        Text("Selamat Sore")
                            .foregroundStyle(isAnswerSelected ? .blue : .gray)
                    }
                    .padding()
                }
            }
        }
    }
}

#Preview {
    MatchItem()
}
