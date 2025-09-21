////
////  HomeCardLevel.swift
////  Dialogua
////
////  Created by Filza Rizki Ramadhan on 16/09/25.
////
//
import SwiftUI
enum Status {
    case completed
    case onProgress
    case locked
}


struct HomeCardLevel: View {
    @State var level: Level
    @State var status: Status
    @State var actionButton: () -> Void    
    @ViewBuilder
    private var backgroundView: some View {
        switch status {
        case .onProgress:
            LinearGradient(
                stops: [
                    .init(color: Color(red: 0.91, green: 0.64, blue: 0.07), location: 0.00),
                    .init(color: Color(red: 1, green: 0.85, blue: 0.45), location: 1.00),
                ],
                startPoint: .bottomLeading,
                endPoint: .topTrailing
            )
        case .completed:
            Color.primary300
        case .locked:
            Color.grey100
        }
    }
    
    var body: some View {
        VStack(spacing: 8){
            HStack {
                VStack {
                    if level.contentType == .quiz && status == .onProgress {
                        Image("icon-do-1")
                    }
                    else if level.contentType == .quiz && status == .completed {
                        Image("icon-done-1")
                    }
                    else if level.contentType == .roleplay && status == .onProgress {
                        Image("icon-roleplay-do")
                    }
                    else if level.contentType == .roleplay && status == .completed {
                        Image("icon-roleplay-done")
                    }
                    else {
                        Image("locked-1")
                    }
                }
                .frame(width: 45, height: 45)
                .background {
                    if status == .completed {
                        LinearGradient(
                            stops: [
                                .init(color: Color(red: 0.91, green: 0.64, blue: 0.07), location: 0.00),
                                .init(color: Color(red: 1, green: 0.85, blue: 0.45), location: 1.00),
                            ],
                            startPoint: .bottomLeading,
                            endPoint: .topTrailing
                        )
                    } else {
                        Color.secondary500
                    }
                }
                
                .cornerRadius(14)
                Spacer()
                VStack{
                    if status == .completed {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 15))
                            .foregroundColor(Color(.correct500))
                    }
                    else {
                        Circle()
                            .frame(width: 15, height: 15)
                            .foregroundColor(Color.secondary500)
                    }
                   
                    Spacer()
                }
            }.frame(maxWidth: .infinity, alignment: .top)
            VStack(spacing: 0) {
                Text("Level \(level.levelNumber)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.black)
                (
                    Text("\(level.contentType.rawValue) ")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.grey300) +
                    Text("- \(level.title)")
                        .font(.system(size: 12))
                        .foregroundColor(.grey300)
                ).frame(maxWidth: .infinity, alignment: .leading)
            }
            Button {
                actionButton()
            } label: {
                Text({
                    switch status {
                    case .completed:
                        return "Completed"
                    case .onProgress:
                        return "Choose"
                    case .locked:
                        return "Locked"
                    }
                }())
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
            }
            .padding(.vertical, 16)
            .frame(maxWidth: .infinity)
            .background(backgroundView)
            .cornerRadius(26)
            .disabled(status == .locked)
            
        }
        .padding(16)
        .background(Color(.white))
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .inset(by: 0.5)
                .stroke(Color(red: 0.96, green: 0.96, blue: 0.96), lineWidth: 1)
            
        )
    }
}
//
//#Preview {
//    HomeCardLevel(level: GetLevelsResponse(id: "ds", level: 1, type: "asd", banner: "ads", description: "dsfds"), status: .completed, actionButton: {})
//}
